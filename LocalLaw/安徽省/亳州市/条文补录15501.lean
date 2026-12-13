import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文节选
第三十条（节选）　违反本条例第十五条规定，驾驶未经登记的电动自行车、残疾人机动轮椅车等非机动车在城市道路上行驶的，由公安机关交通管理部门责令改正，处警告或者五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_cec91aac5cfd_30 : Rule :=
  ⟨"违反本条例第十五条规定，驾驶未经登记的电动自行车、残疾人机动轮椅车等非机动车在城市道路上行驶的", "由公安机关交通管理部门责令改正，处警告或者五十元罚款", .impose⟩
theorem rule_cec91aac5cfd_30 (e : Evidence) :
    inspectCase check_cec91aac5cfd_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cec91aac5cfd_30.situation = .yes ∧ e.responseScope check_cec91aac5cfd_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cec91aac5cfd_30.branch e = .yes ∧
    e.record check_cec91aac5cfd_30.branch check_cec91aac5cfd_30.response = .yes :=
  documented_iff check_cec91aac5cfd_30 e
example : tests check_cec91aac5cfd_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《亳州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08507f38a2ae3
原文节选
第二十四条（节选）　违反本条例规定，有占用、堵塞疏散通道、安全出口、消防车道和无障碍设施，随地吐痰、便溺，乱扔垃圾、倾倒污水，占用公共设施、公共区域，私搭乱建、私拉乱接管线，侵占、损毁公共绿地，从建筑物中抛掷物品等行为的，依照《中华人民共和国生态环境法典》、《中华人民共和国治安管理处罚法》、《中华人民共和国消防法》、《安徽省物业管理条例》、《亳州市城市市容和环境卫生管理条例》、《亳州市城市绿化条例》等法律、法规的规定处理。
明示条件分句·处理依据转引核对
-/
def check_6f4199595f01_24 : Rule :=
  ⟨"违反本条例规定，有占用、堵塞疏散通道、安全出口、消防车道和无障碍设施，随地吐痰、便溺，乱扔垃圾、倾倒污水，占用公共设施、公共区域，私搭乱建、私拉乱接管线，侵占、损毁公共绿地，从建筑物中抛掷物品等行为的", "依照《中华人民共和国生态环境法典》、《中华人民共和国治安管理处罚法》、《中华人民共和国消防法》、《安徽省物业管理条例》、《亳州市城市市容和环境卫生管理条例》、《亳州市城市绿化条例》等法律、法规的规定处理", .refer⟩
theorem rule_6f4199595f01_24 (e : Evidence) :
    inspectCase check_6f4199595f01_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6f4199595f01_24.situation = .yes ∧ e.responseScope check_6f4199595f01_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6f4199595f01_24.branch e = .yes ∧
    e.record check_6f4199595f01_24.branch check_6f4199595f01_24.response = .yes :=
  documented_iff check_6f4199595f01_24 e
example : tests check_6f4199595f01_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
