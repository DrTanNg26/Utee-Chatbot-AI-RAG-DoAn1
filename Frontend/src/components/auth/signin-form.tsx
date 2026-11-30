import { cn } from "@/lib/utils";
import { Button } from "@/components/ui/button";
import { Card, CardContent } from "@/components/ui/card";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label"
import { z } from "zod";
import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";


const signInSchema = z.object({
  username: z.string().min(3, "Tên đăng nhập phải có ít nhất 3 ký tự"),
  password: z.string().min(6, "Mật khẩu phải có ít nhất 6 ký tự"),
});
type SignInFormValues = z.infer<typeof signInSchema>;

export function SigninForm({ className, ...props }: React.ComponentProps<"div">) {
  const {register,handleSubmit, formState: { errors, isSubmitting },
  } = useForm<SignInFormValues>({
    resolver: zodResolver(signInSchema),
  });

  const onSubmit = async (data: SignInFormValues) => {
    /**viet api goi backend de signup */
  };
  return (
    <div className={cn("flex flex-col gap-6", className)} {...props}>
      <Card className="overflow-hidden p-0">
        <CardContent className="grid p-0 md:grid-cols-2">
          <form className="p-6 md:p-8" onSubmit={handleSubmit(onSubmit)}>
            <div className="flex flex-col gap-6">
              {/**header - logo */}
              <div className="flex flex-col items-center text-center gap-1">
                <a href="/" className="mx-auto block w-fit text-center">
                <img src="/logo1.png" alt="logo" className="h-14 w-auto" /></a>
                <h2 className="text-base font-bold">Dang nhap vao Uttee</h2>
                <p className="text-muted-foreground text-lg">Chao mung quay lai</p>
              </div>

              {/**username */}
              <div className="flex flex-col gap-3">
                <Label htmlFor="username" className="w-full text-left text-sm">Ten dang nhap</Label>
                <Input type="text" id="username" placeholder="utee"
                 /**todo: error message */
                {...register("username")} />
                {errors.username && (<p className="text-destructive text-sm">{errors.username.message}</p>)}
              </div>
              {/**password */}
              <div className="flex flex-col gap-3">
                  <Label htmlFor="password" className="w-full text-left text-sm">Mat khau</Label>
                  <Input type="password" id="password" placeholder="123456" 
                  /**todo: error message */
                  {...register("password")}/>
                  {errors.password && (<p className="text-destructive text-sm">{errors.password.message}</p>)}
              </div>

              {/**nut dang nhap */}
              <Button type="submit" className="w-full" disabled={isSubmitting}>Dang nhap</Button>
              <div className="text-center text-sm">Chua co tai khoan ? {""} 
                <a href="/SignUp" className="underline underline-offset-4">Dang ky</a>
              </div>
          </div>
          </form>
          <div className="relative hidden bg-muted md:block">
            <img
              src="/sv.png"
              alt="Image"
              className="h-full w-full object-contain"
            />
          </div>
        </CardContent>
      </Card>
      <div className="px-6 text-center">
        Bằng cách tiếp tục, bạn đồng ý với <a href="#">Điều khoản dịch vụ</a>{" "}
        và <a href="#">Chính sách bảo mật</a> của chúng tôi.
      </div>
    </div>
  )
}