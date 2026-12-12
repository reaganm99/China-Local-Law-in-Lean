import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第十六条（节选）　有关委员会应当提前参与有关方面的法规草案起草工作。
行动时效性核对
-/
def check_79d7e9ae22cb_16 : Rule := ⟨"有关委员会", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_79d7e9ae22cb_16 (e : Evidence) :
    review check_79d7e9ae22cb_16 e = .met ↔ fulfilled check_79d7e9ae22cb_16 e :=
  met_iff check_79d7e9ae22cb_16 e
example : tests check_79d7e9ae22cb_16 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第三十三条（节选）　卫生健康部门应当积极支持养老服务机构根据需要内设医疗卫生机构和老年护理床位，
办理程度核对
-/
def check_05e5cb713eb2_33 : Rule := ⟨"卫生健康部门", .quality, "积极", "支持养老服务机构根据需要内设医疗卫生机构和老年护理床位"⟩
theorem rule_05e5cb713eb2_33 (e : Evidence) :
    review check_05e5cb713eb2_33 e = .met ↔ fulfilled check_05e5cb713eb2_33 e :=
  met_iff check_05e5cb713eb2_33 e
example : tests check_05e5cb713eb2_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第六条（节选）　市、县（市、区）人民政府应当充分运用广播、电视、报刊和新媒体，
办理程度核对
-/
def check_41f9608dc501_6 : Rule := ⟨"市、县（市、区）人民政府", .quality, "充分", "运用广播、电视、报刊和新媒体"⟩
theorem rule_41f9608dc501_6 (e : Evidence) :
    review check_41f9608dc501_6 e = .met ↔ fulfilled check_41f9608dc501_6 e :=
  met_iff check_41f9608dc501_6 e
example : tests check_41f9608dc501_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第十二条（节选）　城市综合管理部门在集中行使行政处罚权时，应当严格遵守法定权限和程序，
办理程度核对
-/
def check_41f9608dc501_12 : Rule := ⟨"城市综合管理部门在集中行使行政处罚权时，", .quality, "严格", "遵守法定权限和程序"⟩
theorem rule_41f9608dc501_12 (e : Evidence) :
    review check_41f9608dc501_12 e = .met ↔ fulfilled check_41f9608dc501_12 e :=
  met_iff check_41f9608dc501_12 e
example : tests check_41f9608dc501_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文节选
第十三条（节选）　项目经理、项目技术负责人、专职安全生产管理人员、项目总监理工程师等人员应当依法履行施工现场管理职责。
行动合法性核对
-/
def check_cb872867fa85_13 : Rule := ⟨"项目经理、项目技术负责人、专职安全生产管理人员、项目总监理工程师等人员", .lawful, "依法", "履行施工现场管理职责"⟩
theorem rule_cb872867fa85_13 (e : Evidence) :
    review check_cb872867fa85_13 e = .met ↔ fulfilled check_cb872867fa85_13 e :=
  met_iff check_cb872867fa85_13 e
example : tests check_cb872867fa85_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文节选
第二十六条（节选）　市、县（市、区）人民政府及其有关部门应当依法对涉及河湖岸线的文化遗产进行挖掘、整理，
行动合法性核对
-/
def check_619024c77c1d_26 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .lawful, "依法", "对涉及河湖岸线的文化遗产进行挖掘、整理"⟩
theorem rule_619024c77c1d_26 (e : Evidence) :
    review check_619024c77c1d_26 e = .met ↔ fulfilled check_619024c77c1d_26 e :=
  met_iff check_619024c77c1d_26 e
example : tests check_619024c77c1d_26 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
