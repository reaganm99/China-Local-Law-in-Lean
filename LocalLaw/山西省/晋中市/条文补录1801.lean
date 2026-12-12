import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第十五条（节选）　县（市、区）人民政府应当根据本行政区域内教育资源的实际情况，合理确定农村地区中小学校、幼儿园布局。
根据实际情况办理
-/
def check_0515e26b9ec8_15 : Rule := ⟨"县（市、区）人民政府", .circumstance, "根据本行政区域内教育资源的实际情况", "合理确定农村地区中小学校、幼儿园布局"⟩
theorem rule_0515e26b9ec8_15 (e : Evidence) :
    review check_0515e26b9ec8_15 e = .missing ↔ gap check_0515e26b9ec8_15 e :=
  gap_iff check_0515e26b9ec8_15 e
example : tests check_0515e26b9ec8_15 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《晋中市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
原文节选
第二条（节选）　其他农村自建房屋建筑活动应当按照《中华人民共和国建筑法》《建设工程质量管理条例》等法律、法规规定，严格执行工程建设项目基本建设程序。
依明示要求办理
-/
def check_866070201625_2 : Rule := ⟨"其他农村自建房屋建筑活动", .instruction, "按照《中华人民共和国建筑法》《建设工程质量管理条例》等法律、法规规定", "严格执行工程建设项目基本建设程序"⟩
theorem rule_866070201625_2 (e : Evidence) :
    review check_866070201625_2 e = .missing ↔ gap check_866070201625_2 e :=
  gap_iff check_866070201625_2 e
example : tests check_866070201625_2 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文节选
第十九条（节选）　市、县（市、区）人民政府应当按照谁产生谁付费的原则，建立生活垃圾处理收费制度。
依明示要求办理
-/
def check_9dc24a9dc065_19 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照谁产生谁付费的原则", "建立生活垃圾处理收费制度"⟩
theorem rule_9dc24a9dc065_19 (e : Evidence) :
    review check_9dc24a9dc065_19 e = .missing ↔ gap check_9dc24a9dc065_19 e :=
  gap_iff check_9dc24a9dc065_19 e
example : tests check_9dc24a9dc065_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
原文节选
第八条（节选）　市、县（市、区）人民政府应当根据本行政区域经济社会发展需要、水资源开发利用和城市发展规模，加强对集中式饮用水水源地的统筹规划和建设。
根据实际情况办理
-/
def check_a0f77e9bab36_8 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据本行政区域经济社会发展需要、水资源开发利用和城市发展规模", "加强对集中式饮用水水源地的统筹规划和建设"⟩
theorem rule_a0f77e9bab36_8 (e : Evidence) :
    review check_a0f77e9bab36_8 e = .missing ↔ gap check_a0f77e9bab36_8 e :=
  gap_iff check_a0f77e9bab36_8 e
example : tests check_a0f77e9bab36_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
原文节选
第二十二条（节选）　市、县（市、区）生态环境、水行政、规划和自然资源、农业农村等主管部门应当按照职责分工，加强对集中式饮用水水源保护区内生产生活等活动的监督检查，
依明示要求办理
-/
def check_a0f77e9bab36_22 : Rule := ⟨"市、县（市、区）生态环境、水行政、规划和自然资源、农业农村等主管部门", .instruction, "按照职责分工", "加强对集中式饮用水水源保护区内生产生活等活动的监督检查"⟩
theorem rule_a0f77e9bab36_22 (e : Evidence) :
    review check_a0f77e9bab36_22 e = .missing ↔ gap check_a0f77e9bab36_22 e :=
  gap_iff check_a0f77e9bab36_22 e
example : tests check_a0f77e9bab36_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
