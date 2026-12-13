import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文节选
第十二条（节选）　鼓励种子企业与科研院所及高等院校构建技术研发平台，开展主要粮食作物、重要经济作物和本地优势特色作物育种攻关，建立以市场为导向、利益共享、风险共担的产学研相结合的种业技术创新体系。
公共服务、行业职责与地方适用事项
-/
-- 鼓励合作构建研发平台的主体。第一项取「种子企业」这类主体或条件，第二项取「科研院所」这类对应事项。
def listedPair_9b896986ddf7_12 (scope item : String) : Bool :=
  (["种子企业"] : List String).contains scope && (["科研院所", "高等院校"] : List String).contains item
theorem rule_9b896986ddf7_12 (s i : String) :
    listedPair_9b896986ddf7_12 s i = true ↔ s ∈ (["种子企业"] : List String) ∧ i ∈ (["科研院所", "高等院校"] : List String) := by
  simp only [listedPair_9b896986ddf7_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9b896986ddf7_12 "种子企业" "科研院所" = true := by decide
example : listedPair_9b896986ddf7_12 "种子企业" "高等院校" = true := by decide
example : listedPair_9b896986ddf7_12 "种子企业" "未列事项" = false := by decide
example : listedPair_9b896986ddf7_12 "未列对象" "高等院校" = false := by decide

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第二十三条（节选）　矿山、危险化学品、金属冶炼、建筑施工、运输、消防、特种设备等行业、领域的生产经营单位，实行主要负责人安全生产承诺制度。
公共服务、行业职责与地方适用事项
-/
-- 相应行业领域的生产经营单位实行的制度。第一项取「矿山」这类主体或条件，第二项取「主要负责人安全生产承诺制度」这类对应事项。
def listedPair_d5ea0dcba52e_23 (scope item : String) : Bool :=
  (["矿山", "危险化学品", "金属冶炼", "建筑施工", "运输", "消防", "特种设备"] : List String).contains scope && (["主要负责人安全生产承诺制度"] : List String).contains item
theorem rule_d5ea0dcba52e_23 (s i : String) :
    listedPair_d5ea0dcba52e_23 s i = true ↔ s ∈ (["矿山", "危险化学品", "金属冶炼", "建筑施工", "运输", "消防", "特种设备"] : List String) ∧ i ∈ (["主要负责人安全生产承诺制度"] : List String) := by
  simp only [listedPair_d5ea0dcba52e_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d5ea0dcba52e_23 "矿山" "主要负责人安全生产承诺制度" = true := by decide
example : listedPair_d5ea0dcba52e_23 "特种设备" "主要负责人安全生产承诺制度" = true := by decide
example : listedPair_d5ea0dcba52e_23 "矿山" "未列事项" = false := by decide
example : listedPair_d5ea0dcba52e_23 "未列对象" "主要负责人安全生产承诺制度" = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第一条（节选）　为实施《中华人民共和国人民防空法》（以下简称人民防空法），结合本省实际，制定本办法。
公共服务、行业职责与地方适用事项
-/
-- 本省办法明示实施的上位法。第一项取「本办法」这类主体或条件，第二项取「中华人民共和国人民防空法」这类对应事项。
def listedPair_eee1ab8ac9ee_1 (scope item : String) : Bool :=
  (["本办法"] : List String).contains scope && (["中华人民共和国人民防空法"] : List String).contains item
theorem rule_eee1ab8ac9ee_1 (s i : String) :
    listedPair_eee1ab8ac9ee_1 s i = true ↔ s ∈ (["本办法"] : List String) ∧ i ∈ (["中华人民共和国人民防空法"] : List String) := by
  simp only [listedPair_eee1ab8ac9ee_1, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_eee1ab8ac9ee_1 "本办法" "中华人民共和国人民防空法" = true := by decide
example : listedPair_eee1ab8ac9ee_1 "本办法" "中华人民共和国人民防空法" = true := by decide
example : listedPair_eee1ab8ac9ee_1 "本办法" "未列事项" = false := by decide
example : listedPair_eee1ab8ac9ee_1 "未列对象" "中华人民共和国人民防空法" = false := by decide

end LocalLaw.Supplement
