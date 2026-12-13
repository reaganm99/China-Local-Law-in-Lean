import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《海南省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977da8bea65670
原文节选
第七条（节选）　本省加强与有关省、自治区、直辖市反间谍工作的协作交流，推动实现信息互通、资源共享、处置联动，有效防范、制止和惩治间谍行为，共同维护国家安全。
法规适用、工作职责和服务内容
-/
-- 地区协作交流的目标。第一项取「有关省」这类主体或条件，第二项取「信息互通」这类对应事项。
def listedPair_6023e6f6b01e_7 (scope item : String) : Bool :=
  (["有关省", "自治区", "直辖市"] : List String).contains scope && (["信息互通", "资源共享", "处置联动"] : List String).contains item
theorem rule_6023e6f6b01e_7 (s i : String) :
    listedPair_6023e6f6b01e_7 s i = true ↔ s ∈ (["有关省", "自治区", "直辖市"] : List String) ∧ i ∈ (["信息互通", "资源共享", "处置联动"] : List String) := by
  simp only [listedPair_6023e6f6b01e_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6023e6f6b01e_7 "有关省" "信息互通" = true := by decide
example : listedPair_6023e6f6b01e_7 "直辖市" "处置联动" = true := by decide
example : listedPair_6023e6f6b01e_7 "有关省" "未列事项" = false := by decide
example : listedPair_6023e6f6b01e_7 "未列对象" "处置联动" = false := by decide

/- 《海南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f859ec38f3
原文节选
第七条（节选）　国防教育的主要内容：学习国防理论、国防战略、国防历史、国防时事、国防精神、国防法制、国防体育、国防科技和国防常识等方面的知识，开展国防技能培训。
法规适用、工作职责和服务内容
-/
-- 明列的教育内容范围。第一项取「国防教育」这类主体或条件，第二项取「国防理论」这类对应事项。
def listedPair_40bead4a1e9c_7 (scope item : String) : Bool :=
  (["国防教育"] : List String).contains scope && (["国防理论", "国防历史", "国防时事", "国防法制", "国防体育"] : List String).contains item
theorem rule_40bead4a1e9c_7 (s i : String) :
    listedPair_40bead4a1e9c_7 s i = true ↔ s ∈ (["国防教育"] : List String) ∧ i ∈ (["国防理论", "国防历史", "国防时事", "国防法制", "国防体育"] : List String) := by
  simp only [listedPair_40bead4a1e9c_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_40bead4a1e9c_7 "国防教育" "国防理论" = true := by decide
example : listedPair_40bead4a1e9c_7 "国防教育" "国防体育" = true := by decide
example : listedPair_40bead4a1e9c_7 "国防教育" "未列事项" = false := by decide
example : listedPair_40bead4a1e9c_7 "未列对象" "国防体育" = false := by decide

/- 《海南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f859ec38f3
原文节选
第八条（节选）　省、市、县、自治县、市辖区实行国防教育联席会议制度，负责国防教育的领导、监督和协调工作。
法规适用、工作职责和服务内容
-/
-- 实行该制度的层级。第一项取「省」这类主体或条件，第二项取「国防教育联席会议制度」这类对应事项。
def listedPair_40bead4a1e9c_8 (scope item : String) : Bool :=
  (["省", "市", "县", "自治县", "市辖区"] : List String).contains scope && (["国防教育联席会议制度"] : List String).contains item
theorem rule_40bead4a1e9c_8 (s i : String) :
    listedPair_40bead4a1e9c_8 s i = true ↔ s ∈ (["省", "市", "县", "自治县", "市辖区"] : List String) ∧ i ∈ (["国防教育联席会议制度"] : List String) := by
  simp only [listedPair_40bead4a1e9c_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_40bead4a1e9c_8 "省" "国防教育联席会议制度" = true := by decide
example : listedPair_40bead4a1e9c_8 "市辖区" "国防教育联席会议制度" = true := by decide
example : listedPair_40bead4a1e9c_8 "省" "未列事项" = false := by decide
example : listedPair_40bead4a1e9c_8 "未列对象" "国防教育联席会议制度" = false := by decide

/- 《海南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f859ec38f3
原文节选
第十七条（节选）　革命历史纪念馆(堂)和烈士陵园等，应当作为国防教育活动场所。
法规适用、工作职责和服务内容
-/
-- 应当作为教育场所的机构。第一项取「革命历史纪念馆(堂)」这类主体或条件，第二项取「国防教育活动场所」这类对应事项。
def listedPair_40bead4a1e9c_17 (scope item : String) : Bool :=
  (["革命历史纪念馆(堂)", "烈士陵园"] : List String).contains scope && (["国防教育活动场所"] : List String).contains item
theorem rule_40bead4a1e9c_17 (s i : String) :
    listedPair_40bead4a1e9c_17 s i = true ↔ s ∈ (["革命历史纪念馆(堂)", "烈士陵园"] : List String) ∧ i ∈ (["国防教育活动场所"] : List String) := by
  simp only [listedPair_40bead4a1e9c_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_40bead4a1e9c_17 "革命历史纪念馆(堂)" "国防教育活动场所" = true := by decide
example : listedPair_40bead4a1e9c_17 "烈士陵园" "国防教育活动场所" = true := by decide
example : listedPair_40bead4a1e9c_17 "革命历史纪念馆(堂)" "未列事项" = false := by decide
example : listedPair_40bead4a1e9c_17 "未列对象" "国防教育活动场所" = false := by decide

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第二十二条（节选）　鼓励经营者制定严于国家及本办法规定的"三包"标准。
法规适用、工作职责和服务内容
-/
-- 鼓励制定严于国家及本办法规定的标准。第一项取「经营者」这类主体或条件，第二项取「三包」这类对应事项。
def listedPair_f748abf5ed92_22 (scope item : String) : Bool :=
  (["经营者"] : List String).contains scope && (["三包"] : List String).contains item
theorem rule_f748abf5ed92_22 (s i : String) :
    listedPair_f748abf5ed92_22 s i = true ↔ s ∈ (["经营者"] : List String) ∧ i ∈ (["三包"] : List String) := by
  simp only [listedPair_f748abf5ed92_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f748abf5ed92_22 "经营者" "三包" = true := by decide
example : listedPair_f748abf5ed92_22 "经营者" "三包" = true := by decide
example : listedPair_f748abf5ed92_22 "经营者" "未列事项" = false := by decide
example : listedPair_f748abf5ed92_22 "未列对象" "三包" = false := by decide

/- 《海南省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a7785095a
原文节选
第四条（节选）　集会、游行、示威的主管机关，是集会、游行、示威举行地的市、县、自治县公安局。
法规适用、工作职责和服务内容
-/
-- 首句一般情形下举行地为自治县时的主管机关。第一项取「集会」这类主体或条件，第二项取「自治县公安局」这类对应事项。
def listedPair_b0ec215c7918_4 (scope item : String) : Bool :=
  (["集会", "游行", "示威"] : List String).contains scope && (["自治县公安局"] : List String).contains item
theorem rule_b0ec215c7918_4 (s i : String) :
    listedPair_b0ec215c7918_4 s i = true ↔ s ∈ (["集会", "游行", "示威"] : List String) ∧ i ∈ (["自治县公安局"] : List String) := by
  simp only [listedPair_b0ec215c7918_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b0ec215c7918_4 "集会" "自治县公安局" = true := by decide
example : listedPair_b0ec215c7918_4 "示威" "自治县公安局" = true := by decide
example : listedPair_b0ec215c7918_4 "集会" "未列事项" = false := by decide
example : listedPair_b0ec215c7918_4 "未列对象" "自治县公安局" = false := by decide

/- 《海南省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a7785095a
原文节选
第十八条（节选）　禁止任何人采取暴力、胁迫、收买或其他方法迫使他人参加集会、游行、示威，或阻止他人退出集会、游行、示威。
法规适用、工作职责和服务内容
-/
-- 限集会游行示威中禁止以所列方法干预他人意愿的行为。第一项取「暴力」这类主体或条件，第二项取「迫使他人参加」这类对应事项。
def listedPair_b0ec215c7918_18 (scope item : String) : Bool :=
  (["暴力", "胁迫", "收买"] : List String).contains scope && (["迫使他人参加", "阻止他人退出"] : List String).contains item
theorem rule_b0ec215c7918_18 (s i : String) :
    listedPair_b0ec215c7918_18 s i = true ↔ s ∈ (["暴力", "胁迫", "收买"] : List String) ∧ i ∈ (["迫使他人参加", "阻止他人退出"] : List String) := by
  simp only [listedPair_b0ec215c7918_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b0ec215c7918_18 "暴力" "迫使他人参加" = true := by decide
example : listedPair_b0ec215c7918_18 "收买" "阻止他人退出" = true := by decide
example : listedPair_b0ec215c7918_18 "暴力" "未列事项" = false := by decide
example : listedPair_b0ec215c7918_18 "未列对象" "阻止他人退出" = false := by decide

end LocalLaw.Supplement
