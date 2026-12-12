import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第十一条（节选）　任何单位和个人有权对违反城市市容和环境卫生管理规定的行为进行劝阻和举报。
主体权利行使
-/
def check_7241e41a0088_11 : Rule := ⟨.right, none, some "任何单位和个人", "对违反城市市容和环境卫生管理规定的行为进行劝阻和举报"⟩
theorem rule_7241e41a0088_11 (x : Request) :
    basis check_7241e41a0088_11 x = .entitled ↔ established check_7241e41a0088_11 x :=
  basis_iff check_7241e41a0088_11 x
example : tests check_7241e41a0088_11 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《张家口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
原文节选
第二十四条（节选）　任何单位和个人有权对不文明行为予以劝阻、投诉、举报。
主体权利行使
-/
def check_29ecb65061d1_24 : Rule := ⟨.right, none, some "任何单位和个人", "对不文明行为予以劝阻、投诉、举报"⟩
theorem rule_29ecb65061d1_24 (x : Request) :
    basis check_29ecb65061d1_24 x = .entitled ↔ established check_29ecb65061d1_24 x :=
  basis_iff check_29ecb65061d1_24 x
example : tests check_29ecb65061d1_24 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《张家口市无障碍设施建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8eb5933104
原文节选
第六条（节选）　其他社会团体及有关单位和个人可以就无障碍设施建设管理情况向主管部门、单位提出意见和建议。
主体许可行为
-/
def check_6d97ed1f1c34_6 : Rule := ⟨.may, none, some "其他社会团体及有关单位和个人", "就无障碍设施建设管理情况向主管部门、单位提出意见和建议"⟩
theorem rule_6d97ed1f1c34_6 (x : Request) :
    basis check_6d97ed1f1c34_6 x = .allowed ↔ established check_6d97ed1f1c34_6 x :=
  basis_iff check_6d97ed1f1c34_6 x
example : tests check_6d97ed1f1c34_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第二十三条（节选）　业主可以成立业主大会。
主体许可行为
-/
def check_499e39475d2a_23 : Rule := ⟨.may, none, some "业主", "成立业主大会"⟩
theorem rule_499e39475d2a_23 (x : Request) :
    basis check_499e39475d2a_23 x = .allowed ↔ established check_499e39475d2a_23 x :=
  basis_iff check_499e39475d2a_23 x
example : tests check_499e39475d2a_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第四十条（节选）　业主大会或者业主委员会作出的决定侵害业主合法权益的，受侵害的业主可以请求人民法院予以撤销。
条件许可行为
-/
def check_499e39475d2a_40 : Rule := ⟨.may, some "业主大会或者业主委员会作出的决定侵害业主合法权益的", some "受侵害的业主", "请求人民法院予以撤销"⟩
theorem rule_499e39475d2a_40 (x : Request) :
    basis check_499e39475d2a_40 x = .allowed ↔ established check_499e39475d2a_40 x :=
  basis_iff check_499e39475d2a_40 x
example : tests check_499e39475d2a_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第六十八条（节选）　劝阻、制止无效的，可以向有关主管部门报告或者投诉；
条件许可行为
-/
def check_499e39475d2a_68 : Rule := ⟨.may, some "劝阻、制止无效的", none, "向有关主管部门报告或者投诉"⟩
theorem rule_499e39475d2a_68 (x : Request) :
    basis check_499e39475d2a_68 x = .allowed ↔ established check_499e39475d2a_68 x :=
  basis_iff check_499e39475d2a_68 x
example : tests check_499e39475d2a_68 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第二十六条（节选）　生活垃圾收集、运输单位发现交付的生活垃圾不符合分类要求的，有权要求生活垃圾分类投放管理责任人改正；
条件权利行使
-/
def check_1f51a4a674b7_26 : Rule := ⟨.right, some "生活垃圾收集、运输单位发现交付的生活垃圾不符合分类要求的", none, "要求生活垃圾分类投放管理责任人改正"⟩
theorem rule_1f51a4a674b7_26 (x : Request) :
    basis check_1f51a4a674b7_26 x = .entitled ↔ established check_1f51a4a674b7_26 x :=
  basis_iff check_1f51a4a674b7_26 x
example : tests check_1f51a4a674b7_26 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第三十二条（节选）　蔚县人民政府可以采取收购、产权置换等方式对非国有历史建筑进行保护利用。
主体许可行为
-/
def check_87f7cfd59687_32 : Rule := ⟨.may, none, some "蔚县人民政府", "采取收购、产权置换等方式对非国有历史建筑进行保护利用"⟩
theorem rule_87f7cfd59687_32 (x : Request) :
    basis check_87f7cfd59687_32 x = .allowed ↔ established check_87f7cfd59687_32 x :=
  basis_iff check_87f7cfd59687_32 x
example : tests check_87f7cfd59687_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
