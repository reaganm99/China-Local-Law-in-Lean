import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第十三条（节选）　制定、修订公共资源交易目录应当公开征求意见，涉及重大公共利益的，应当组织论证或者听证，报经市人民政府批准后公布。
报批后单项程序核对
-/
def check_8d9ba4f5e1fb_13 : Rule := ⟨"制定、修订公共资源交易目录应当公开征求意见，涉及重大公共利益的，应当组织论证或者听证，", "报经", "市人民政府", .approval, .publish, none⟩
theorem rule_8d9ba4f5e1fb_13 (e : Evidence) : review check_8d9ba4f5e1fb_13 e = .met ↔ inOrder check_8d9ba4f5e1fb_13 e :=
  ordered_iff check_8d9ba4f5e1fb_13 e
example : tests check_8d9ba4f5e1fb_13 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第十二条（节选）　市、县（市）区城乡建设主管部门应当会同有关部门以城市更新项目库为基础，编制城市更新年度实施计划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_efbf6f3cbffc_12 : Rule := ⟨"市、县（市）区城乡建设主管部门应当会同有关部门以城市更新项目库为基础，编制城市更新年度实施计划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_efbf6f3cbffc_12 (e : Evidence) : review check_efbf6f3cbffc_12 e = .met ↔ inOrder check_efbf6f3cbffc_12 e :=
  ordered_iff check_efbf6f3cbffc_12 e
example : tests check_efbf6f3cbffc_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第七条（节选）　市、县（市）城乡建设行政主管部门应当会同自然资源和规划、生态环境等有关部门，根据国土空间总体规划编制集中供热专项规划，报本级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_ee7cbd50941c_7 : Rule := ⟨"市、县（市）城乡建设行政主管部门应当会同自然资源和规划、生态环境等有关部门，根据国土空间总体规划编制集中供热专项规划，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_ee7cbd50941c_7 (e : Evidence) : review check_ee7cbd50941c_7 e = .met ↔ inOrder check_ee7cbd50941c_7 e :=
  ordered_iff check_ee7cbd50941c_7 e
example : tests check_ee7cbd50941c_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文节选
第六条（节选）　大气环境质量功能区划，由市生态环境主管部门会同市发展改革、规划等部门，根据城市总体规划和大气污染防治规划划分，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_efcd18cdaea5_6 : Rule := ⟨"大气环境质量功能区划，由市生态环境主管部门会同市发展改革、规划等部门，根据城市总体规划和大气污染防治规划划分，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_efcd18cdaea5_6 (e : Evidence) : review check_efcd18cdaea5_6 e = .met ↔ inOrder check_efcd18cdaea5_6 e :=
  ordered_iff check_efcd18cdaea5_6 e
example : tests check_efcd18cdaea5_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第十五条（节选）　市城市管理部门应当会同自然资源和规划、建设等有关部门，根据国家城市容貌标准，结合本市实际情况，制定本市城市容貌标准，报市人民政府批准后公布实施。
报批后两项程序核对
-/
def check_de04d8fbddfd_15 : Rule := ⟨"市城市管理部门应当会同自然资源和规划、建设等有关部门，根据国家城市容貌标准，结合本市实际情况，制定本市城市容貌标准，", "报", "市人民政府", .approval, .publish, some .implement⟩
theorem rule_de04d8fbddfd_15 (e : Evidence) : review check_de04d8fbddfd_15 e = .met ↔ inOrder check_de04d8fbddfd_15 e :=
  ordered_iff check_de04d8fbddfd_15 e
example : tests check_de04d8fbddfd_15 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《合肥市市直机关公务员转任办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce3f81bab
原文节选
第十五条（节选）　公务员因任职回避等特殊原因需要及时进行跨部门转任或者系统内转任的，由各部门提出，报市公务员主管部门批准后实施。
报批后单项程序核对
-/
def check_0f53aeecd945_15 : Rule := ⟨"公务员因任职回避等特殊原因需要及时进行跨部门转任或者系统内转任的，由各部门提出，", "报", "市公务员主管部门", .approval, .implement, none⟩
theorem rule_0f53aeecd945_15 (e : Evidence) : review check_0f53aeecd945_15 e = .met ↔ inOrder check_0f53aeecd945_15 e :=
  ordered_iff check_0f53aeecd945_15 e
example : tests check_0f53aeecd945_15 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第三十七条（节选）　市、县（市）区水行政主管部门会同同级环境保护行政部门和其他有关部门，按照流域综合规划、水资源保护和经济社会发展的要求，拟定本行政区域内河流、湖泊、水库、渠道的水功能区划，报同级人民政府批准后执行，
报批后单项程序核对
-/
def check_c6737056e579_37 : Rule := ⟨"市、县（市）区水行政主管部门会同同级环境保护行政部门和其他有关部门，按照流域综合规划、水资源保护和经济社会发展的要求，拟定本行政区域内河流、湖泊、水库、渠道的水功能区划，", "报", "同级人民政府", .approval, .execute, none⟩
theorem rule_c6737056e579_37 (e : Evidence) : review check_c6737056e579_37 e = .met ↔ inOrder check_c6737056e579_37 e :=
  ordered_iff check_c6737056e579_37 e
example : tests check_c6737056e579_37 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
