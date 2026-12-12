import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第十六条（节选）　建设单位未及时履行告知义务的，已售物业业主二十名以上业主可以书面告知。
条件许可行为
-/
def check_fce4f4cb8ec2_16 : Rule := ⟨.may, some "建设单位未及时履行告知义务的", some "已售物业业主二十名以上业主", "书面告知"⟩
theorem rule_fce4f4cb8ec2_16 (x : Request) :
    basis check_fce4f4cb8ec2_16 x = .allowed ↔ established check_fce4f4cb8ec2_16 x :=
  basis_iff check_fce4f4cb8ec2_16 x
example : tests check_fce4f4cb8ec2_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第三十四条（节选）　业主认为业主大会、业主委员会作出的决定损害其合法权益的，受侵害的业主可以请求人民法院予以撤销。
条件许可行为
-/
def check_fce4f4cb8ec2_34 : Rule := ⟨.may, some "业主认为业主大会、业主委员会作出的决定损害其合法权益的", some "受侵害的业主", "请求人民法院予以撤销"⟩
theorem rule_fce4f4cb8ec2_34 (x : Request) :
    basis check_fce4f4cb8ec2_34 x = .allowed ↔ established check_fce4f4cb8ec2_34 x :=
  basis_iff check_fce4f4cb8ec2_34 x
example : tests check_fce4f4cb8ec2_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第七条（节选）　发现任何单位和个人有污染大气环境行为的，有权向生态环境主管部门举报。
条件权利行使
-/
def check_b5e6b62656eb_7 : Rule := ⟨.right, some "发现任何单位和个人有污染大气环境行为的", none, "向生态环境主管部门举报"⟩
theorem rule_b5e6b62656eb_7 (x : Request) :
    basis check_b5e6b62656eb_7 x = .entitled ↔ established check_b5e6b62656eb_7 x :=
  basis_iff check_b5e6b62656eb_7 x
example : tests check_b5e6b62656eb_7 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第十五条（节选）　市、县（区）生态环境主管部门和其他负有大气污染防治监督管理职责的部门有权依法对向大气排放污染物的企业事业单位、其他生产经营者以及生态环境技术服务机构等进行现场检查。
主体权利行使
-/
def check_b5e6b62656eb_15 : Rule := ⟨.right, none, some "市、县（区）生态环境主管部门和其他负有大气污染防治监督管理职责的部门", "依法对向大气排放污染物的企业事业单位、其他生产经营者以及生态环境技术服务机构等进行现场检查"⟩
theorem rule_b5e6b62656eb_15 (x : Request) :
    basis check_b5e6b62656eb_15 x = .entitled ↔ established check_b5e6b62656eb_15 x :=
  basis_iff check_b5e6b62656eb_15 x
example : tests check_b5e6b62656eb_15 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文节选
第八条（节选）　市人民政府可以组织有关部门制定本市海绵城市建设技术标准。
主体许可行为
-/
def check_1b6df95c55ff_8 : Rule := ⟨.may, none, some "市人民政府", "组织有关部门制定本市海绵城市建设技术标准"⟩
theorem rule_1b6df95c55ff_8 (x : Request) :
    basis check_1b6df95c55ff_8 x = .allowed ↔ established check_1b6df95c55ff_8 x :=
  basis_iff check_1b6df95c55ff_8 x
example : tests check_1b6df95c55ff_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《商洛市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0
原文节选
第二十一条（节选）　市、县（区）人民政府可以根据实际需要设立陕南民歌保护传承发展研究机构。
主体许可行为
-/
def check_b5ce8fb7e257_21 : Rule := ⟨.may, none, some "市、县（区）人民政府", "根据实际需要设立陕南民歌保护传承发展研究机构"⟩
theorem rule_b5ce8fb7e257_21 (x : Request) :
    basis check_b5ce8fb7e257_21 x = .allowed ↔ established check_b5ce8fb7e257_21 x :=
  basis_iff check_b5ce8fb7e257_21 x
example : tests check_b5ce8fb7e257_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
