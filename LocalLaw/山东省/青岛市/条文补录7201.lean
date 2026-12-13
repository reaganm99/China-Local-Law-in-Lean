import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第四十六条（节选）　市、区（市）人民政府建立养老护理人员岗位补贴制度。
制度建设动作核对
-/
def check_ad080f2d3d6f_46 : Rule :=
  ⟨"市、区（市）人民政府", .stated, "", .establish, none, "养老护理人员岗位补贴制度"⟩
theorem rule_ad080f2d3d6f_46 (e : Evidence) :
    review check_ad080f2d3d6f_46 e = .matched ↔ confirmed check_ad080f2d3d6f_46 e :=
  matched_iff check_ad080f2d3d6f_46 e
example : tests check_ad080f2d3d6f_46 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第十八条（节选）　建筑节能工程实行质量保修制度。
制度运行与推行核对
-/
def check_f571ba7bf12b_18 : Rule :=
  ⟨"建筑节能工程", .stated, "", .operate, none, "质量保修制度"⟩
theorem rule_f571ba7bf12b_18 (e : Evidence) :
    review check_f571ba7bf12b_18 e = .matched ↔ confirmed check_f571ba7bf12b_18 e :=
  matched_iff check_f571ba7bf12b_18 e
example : tests check_f571ba7bf12b_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第四十条（节选）　河道采砂实行许可制度，
制度运行与推行核对
-/
def check_a4849ce809c9_40 : Rule :=
  ⟨"河道采砂", .stated, "", .operate, none, "许可制度"⟩
theorem rule_a4849ce809c9_40 (e : Evidence) :
    review check_a4849ce809c9_40 e = .matched ↔ confirmed check_a4849ce809c9_40 e :=
  matched_iff check_a4849ce809c9_40 e
example : tests check_a4849ce809c9_40 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第二十五条（节选）　本市建立以企业为主体、市场为导向、产学研深度融合的技术创新体系，
制度建设动作核对
-/
def check_ab0717cf7995_25 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "以企业为主体、市场为导向、产学研深度融合的技术创新体系"⟩
theorem rule_ab0717cf7995_25 (e : Evidence) :
    review check_ab0717cf7995_25 e = .matched ↔ confirmed check_ab0717cf7995_25 e :=
  matched_iff check_ab0717cf7995_25 e
example : tests check_ab0717cf7995_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第二十二条（节选）　市人民政府建立全市统一的突发事件应急平台体系，
制度建设动作核对
-/
def check_4cd48f082797_22 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "全市统一的突发事件应急平台体系"⟩
theorem rule_4cd48f082797_22 (e : Evidence) :
    review check_4cd48f082797_22 e = .matched ↔ confirmed check_4cd48f082797_22 e :=
  matched_iff check_4cd48f082797_22 e
example : tests check_4cd48f082797_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第八条（节选）　胶州湾的保护管理工作实行分级、分部门管理，
制度运行与推行核对
-/
def check_d42550b1628a_8 : Rule :=
  ⟨"胶州湾的保护管理工作", .stated, "", .operate, none, "分级、分部门管理"⟩
theorem rule_d42550b1628a_8 (e : Evidence) :
    review check_d42550b1628a_8 e = .matched ↔ confirmed check_d42550b1628a_8 e :=
  matched_iff check_d42550b1628a_8 e
example : tests check_d42550b1628a_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
