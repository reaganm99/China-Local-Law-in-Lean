import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文节选
第二十三条（节选）　绿地管理养护责任人应当按照城市绿化养护规范对管辖范围内的绿地进行管理和养护，
行动与明示依据核对
-/
def check_ee089d6b8452_23 : Rule := ⟨"绿地管理养护责任人", .reference, "按照城市绿化养护规范", "对管辖范围内的绿地进行管理和养护"⟩
theorem rule_ee089d6b8452_23 (e : Evidence) :
    review check_ee089d6b8452_23 e = .met ↔ fulfilled check_ee089d6b8452_23 e :=
  met_iff check_ee089d6b8452_23 e
example : tests check_ee089d6b8452_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文节选
第十二条（节选）　新建独立占地的集中式充换电站，应当依法办理建设用地规划许可、建设工程规划许可和施工许可手续。
行动合法性核对
-/
def check_3d6189a46710_12 : Rule := ⟨"新建独立占地的集中式充换电站，", .lawful, "依法", "办理建设用地规划许可、建设工程规划许可和施工许可手续"⟩
theorem rule_3d6189a46710_12 (e : Evidence) :
    review check_3d6189a46710_12 e = .met ↔ fulfilled check_3d6189a46710_12 e :=
  met_iff check_3d6189a46710_12 e
example : tests check_3d6189a46710_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文节选
第二十六条（节选）　市、县（区）人民政府应当依法保障新建集中式充换电站项目用地合理需求，
行动合法性核对
-/
def check_3d6189a46710_26 : Rule := ⟨"市、县（区）人民政府", .lawful, "依法", "保障新建集中式充换电站项目用地合理需求"⟩
theorem rule_3d6189a46710_26 (e : Evidence) :
    review check_3d6189a46710_26 e = .met ↔ fulfilled check_3d6189a46710_26 e :=
  met_iff check_3d6189a46710_26 e
example : tests check_3d6189a46710_26 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
原文节选
第十八条（节选）　市、县人民政府应当充分利用城市边角空闲土地、中心城区功能搬迁腾出土地、城市公共设施新改建预留土地建设停车场。
办理程度核对
-/
def check_892e1d1ea7c3_18 : Rule := ⟨"市、县人民政府", .quality, "充分", "利用城市边角空闲土地、中心城区功能搬迁腾出土地、城市公共设施新改建预留土地建设停车场"⟩
theorem rule_892e1d1ea7c3_18 (e : Evidence) :
    review check_892e1d1ea7c3_18 e = .met ↔ fulfilled check_892e1d1ea7c3_18 e :=
  met_iff check_892e1d1ea7c3_18 e
example : tests check_892e1d1ea7c3_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第三十九条（节选）　市、县（区）人民政府及其相关部门应当依法保障柳州螺蛳粉产业用地合理需求，
行动合法性核对
-/
def check_5515cb2c5de3_39 : Rule := ⟨"市、县（区）人民政府及其相关部门", .lawful, "依法", "保障柳州螺蛳粉产业用地合理需求"⟩
theorem rule_5515cb2c5de3_39 (e : Evidence) :
    review check_5515cb2c5de3_39 e = .met ↔ fulfilled check_5515cb2c5de3_39 e :=
  met_iff check_5515cb2c5de3_39 e
example : tests check_5515cb2c5de3_39 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
