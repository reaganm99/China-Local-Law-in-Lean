import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《湖州市智能网联车辆产业创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bae7cbf4adc
原文节选
第三十二条（节选）　（二）功能型无人车，是指搭载传感器、控制器、执行器等装置，融合现代通信与网络技术，采用无驾驶舱设计，具备自动行驶功能，用于物流、巡检、零售、环卫等特定用途的轮式设备。
分项释义同一对象核对
-/
def check_88b65eb38de8_32 : Rule :=
  ⟨"功能型无人车", "搭载传感器、控制器、执行器等装置，融合现代通信与网络技术，采用无驾驶舱设计，具备自动行驶功能，用于物流、巡检、零售、环卫等特定用途", "轮式设备", none⟩
theorem rule_88b65eb38de8_32 (e : Evidence) :
    positive (review check_88b65eb38de8_32 e) ↔ confirmed check_88b65eb38de8_32 e :=
  positive_iff check_88b65eb38de8_32 e
example : tests check_88b65eb38de8_32 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文节选
第三十六条（节选）　公共停车场，是指供社会公众停放机动车的停车场。
术语与末尾属类同一对象核对
-/
def check_613df14624c2_36 : Rule :=
  ⟨"公共停车场", "供社会公众停放机动车", "停车场", none⟩
theorem rule_613df14624c2_36 (e : Evidence) :
    positive (review check_613df14624c2_36 e) ↔ confirmed check_613df14624c2_36 e :=
  positive_iff check_613df14624c2_36 e
example : tests check_613df14624c2_36 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
