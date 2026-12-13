import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第三十八条（节选）　供水企业应当根据用水户的用水类别、范围，按照价格主管部门公布的价格标准计收水费，用水单位和个人应当按时足额缴纳水费。
义务和义务分句分别核对
-/
def check_b3d531296679_38 : Rule :=
  ⟨⟨"供水企业", .duty, "根据用水户的用水类别、范围，按照价格主管部门公布的价格标准计收水费"⟩, ⟨"用水单位和个人", .duty, "按时足额缴纳水费"⟩⟩
theorem rule_b3d531296679_38 (a b : Evidence) :
    verified check_b3d531296679_38.first a (review check_b3d531296679_38 a b).1 ∧
    verified check_b3d531296679_38.second b (review check_b3d531296679_38 a b).2 :=
  verified_pair check_b3d531296679_38 a b
example : tests check_b3d531296679_38 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第三十六条（节选）　市人民政府绿化行政主管部门应当根据城市绿化需要制定绿化规范和标准，建立健全日常监督管理制度；除履行自身承担的绿化建设和保护管理职责外，应当对其他绿地保护管理责任人履行职责进行督促检查。
义务和义务分句分别核对
-/
def check_e4c762e9c138_36 : Rule :=
  ⟨⟨"市人民政府绿化行政主管部门", .duty, "根据城市绿化需要制定绿化规范和标准，建立健全日常监督管理制度"⟩, ⟨"除履行自身承担的绿化建设和保护管理职责外，", .duty, "对其他绿地保护管理责任人履行职责进行督促检查"⟩⟩
theorem rule_e4c762e9c138_36 (a b : Evidence) :
    verified check_e4c762e9c138_36.first a (review check_e4c762e9c138_36 a b).1 ∧
    verified check_e4c762e9c138_36.second b (review check_e4c762e9c138_36 a b).2 :=
  verified_pair check_e4c762e9c138_36 a b
example : tests check_e4c762e9c138_36 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第三十四条（节选）　公墓应当以节地安葬为导向，控制墓穴占地面积，禁止超面积建造坟墓。
义务和禁令分句分别核对
-/
def check_8804e5c6d0ff_34 : Rule :=
  ⟨⟨"公墓", .duty, "以节地安葬为导向，控制墓穴占地面积"⟩, ⟨"", .ban, "超面积建造坟墓"⟩⟩
theorem rule_8804e5c6d0ff_34 (a b : Evidence) :
    verified check_8804e5c6d0ff_34.first a (review check_8804e5c6d0ff_34 a b).1 ∧
    verified check_8804e5c6d0ff_34.second b (review check_8804e5c6d0ff_34 a b).2 :=
  verified_pair check_8804e5c6d0ff_34 a b
example : tests check_8804e5c6d0ff_34 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
