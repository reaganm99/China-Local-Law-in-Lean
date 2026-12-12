import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第三条（节选）　发展供热事业应当遵循政府主导、企业经营、保障安全、节能环保、规范服务的原则。
并列原则核对
-/
def check_4e48627bf47d_3 : Rule := ⟨.principles, "发展供热事业", "遵循", "政府主导", ["企业经营", "保障安全", "节能环保", "规范服务"]⟩
theorem rule_4e48627bf47d_3 (e : Evidence) :
    review check_4e48627bf47d_3 e = .unmet ↔ gap check_4e48627bf47d_3 e :=
  gap_iff check_4e48627bf47d_3 e
example : tests check_4e48627bf47d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第十条（节选）　换热站的建设应当符合国家和省有关建筑节能强制性标准和设计规范要求，
规定要求核对
-/
def check_4e48627bf47d_10 : Rule := ⟨.provisions, "换热站的建设", "符合", "国家和省有关建筑节能强制性标准和设计规范要求", []⟩
theorem rule_4e48627bf47d_10 (e : Evidence) :
    review check_4e48627bf47d_10 e = .unmet ↔ gap check_4e48627bf47d_10 e :=
  gap_iff check_4e48627bf47d_10 e
example : tests check_4e48627bf47d_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第三条（节选）　制定地方性法规，应当遵守法律关于设区的市立法权限和立法程序的规定。
规定要求核对
-/
def check_8cc1596624e5_3 : Rule := ⟨.provisions, "制定地方性法规，", "遵守", "法律关于设区的市立法权限和立法程序的规定", []⟩
theorem rule_8cc1596624e5_3 (e : Evidence) :
    review check_8cc1596624e5_3 e = .unmet ↔ gap check_8cc1596624e5_3 e :=
  gap_iff check_8cc1596624e5_3 e
example : tests check_8cc1596624e5_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《聊城市危险废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0242f69cb7fca
原文节选
第二十一条（节选）　危险废物产生、收集、贮存、运输、利用、处置单位应当遵守安全操作规范，
标准规范核对
-/
def check_3bbf19720111_21 : Rule := ⟨.technical, "危险废物产生、收集、贮存、运输、利用、处置单位", "遵守", "安全操作规范", []⟩
theorem rule_3bbf19720111_21 (e : Evidence) :
    review check_3bbf19720111_21 e = .unmet ↔ gap check_3bbf19720111_21 e :=
  gap_iff check_3bbf19720111_21 e
example : tests check_3bbf19720111_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第二十四条（节选）　利用气球、飞艇、无人机等升空器具设置户外广告，应当遵守航空管制法律、法规的规定，
规定要求核对
-/
def check_6686af0e959d_24 : Rule := ⟨.provisions, "利用气球、飞艇、无人机等升空器具设置户外广告，", "遵守", "航空管制法律、法规的规定", []⟩
theorem rule_6686af0e959d_24 (e : Evidence) :
    review check_6686af0e959d_24 e = .unmet ↔ gap check_6686af0e959d_24 e :=
  gap_iff check_6686af0e959d_24 e
example : tests check_6686af0e959d_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第二十五条（节选）　以电子显示装置形式设置户外广告设施，应当遵守国家、省、市网络安全管理的规定和设置方案关于运行时间的要求，
规定要求核对
-/
def check_6686af0e959d_25 : Rule := ⟨.provisions, "以电子显示装置形式设置户外广告设施，", "遵守", "国家、省、市网络安全管理的规定和设置方案关于运行时间的要求", []⟩
theorem rule_6686af0e959d_25 (e : Evidence) :
    review check_6686af0e959d_25 e = .unmet ↔ gap check_6686af0e959d_25 e :=
  gap_iff check_6686af0e959d_25 e
example : tests check_6686af0e959d_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第三十九条（节选）　人工回灌补给地下水，应当符合相关的水质标准，
标准规范核对
-/
def check_c05b328b2e02_39 : Rule := ⟨.technical, "人工回灌补给地下水，", "符合", "相关的水质标准", []⟩
theorem rule_c05b328b2e02_39 (e : Evidence) :
    review check_c05b328b2e02_39 e = .unmet ↔ gap check_c05b328b2e02_39 e :=
  gap_iff check_c05b328b2e02_39 e
example : tests check_c05b328b2e02_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
