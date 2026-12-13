import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第六条（节选）　县级以上人民政府应当将涉及未成年人保护的身心健康促进、合法权益维护、违法犯罪预防等工作纳入政府购买服务的范围。
层级履行核对
-/
def check_8874921c0d76_6 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "将涉及未成年人保护的身心健康促进、合法权益维护、违法犯罪预防等工作纳入政府购买服务的范围"⟩
theorem rule_8874921c0d76_6 (e : Evidence) :
    review check_8874921c0d76_6 e = .differentLevel ↔
    (e check_8874921c0d76_6).area = .yes ∧ ∃ k, (e check_8874921c0d76_6).category = some k ∧
      k ∉ check_8874921c0d76_6.named := other_level_iff check_8874921c0d76_6 e
example : tests check_8874921c0d76_6 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第四十六条（节选）　县级以上人民政府应当逐步建立和完善惠民殡葬政策，对困难家庭中的老年人去世后实行火葬的，减免基本殡葬服务等费用。
层级履行核对
-/
def check_d3d3cafba063_46 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "逐步建立和完善惠民殡葬政策，对困难家庭中的老年人去世后实行火葬的，减免基本殡葬服务等费用"⟩
theorem rule_d3d3cafba063_46 (e : Evidence) :
    review check_d3d3cafba063_46 e = .differentLevel ↔
    (e check_d3d3cafba063_46).area = .yes ∧ ∃ k, (e check_d3d3cafba063_46).category = some k ∧
      k ∉ check_d3d3cafba063_46.named := other_level_iff check_d3d3cafba063_46 e
example : tests check_d3d3cafba063_46 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第五条（节选）　县级以上人民政府应当支持民用建筑节能新技术、新工艺、新材料、新设备、新产品的开发与推广使用，限制或者禁止使用能源消耗高的技术、工艺、材料、设备和产品。
层级履行核对
-/
def check_bc71b5b9cbe7_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "支持民用建筑节能新技术、新工艺、新材料、新设备、新产品的开发与推广使用，限制或者禁止使用能源消耗高的技术、工艺、材料、设备和产品"⟩
theorem rule_bc71b5b9cbe7_5 (e : Evidence) :
    review check_bc71b5b9cbe7_5 e = .differentLevel ↔
    (e check_bc71b5b9cbe7_5).area = .yes ∧ ∃ k, (e check_bc71b5b9cbe7_5).category = some k ∧
      k ∉ check_bc71b5b9cbe7_5.named := other_level_iff check_bc71b5b9cbe7_5 e
example : tests check_bc71b5b9cbe7_5 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第二十九条（节选）　县级以上人民政府林业主管部门应当组织、协调有关主管部门、科研机构以及湿地管理机构对湿地资源、湿地利用状况进行动态监测，对湿地的生态状况进行调查、监测和评估，及时汇总有关监测数据。
层级履行核对
-/
def check_36065208b626_29 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "林业主管部门"), false, .duty, "组织、协调有关主管部门、科研机构以及湿地管理机构对湿地资源、湿地利用状况进行动态监测，对湿地的生态状况进行调查、监测和评估，及时汇总有关监测数据"⟩
theorem rule_36065208b626_29 (e : Evidence) :
    review check_36065208b626_29 e = .differentLevel ↔
    (e check_36065208b626_29).area = .yes ∧ ∃ k, (e check_36065208b626_29).category = some k ∧
      k ∉ check_36065208b626_29.named := other_level_iff check_36065208b626_29 e
example : tests check_36065208b626_29 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第三十八条（节选）　县级以上人民政府应当采取措施，鼓励电梯设计、制造、使用管理和维护保养单位利用物联网、大数据等先进技术和信息化手段建立电梯安全运行监测系统，对在用电梯的运行和维护保养情况实施安全监测，并向特种设备安全监督管理部门报送相关信息。
层级履行核对
-/
def check_aa9480b84d91_38 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "采取措施，鼓励电梯设计、制造、使用管理和维护保养单位利用物联网、大数据等先进技术和信息化手段建立电梯安全运行监测系统，对在用电梯的运行和维护保养情况实施安全监测，并向特种设备安全监督管理部门报送相关信息"⟩
theorem rule_aa9480b84d91_38 (e : Evidence) :
    review check_aa9480b84d91_38 e = .differentLevel ↔
    (e check_aa9480b84d91_38).area = .yes ∧ ∃ k, (e check_aa9480b84d91_38).category = some k ∧
      k ∉ check_aa9480b84d91_38.named := other_level_iff check_aa9480b84d91_38 e
example : tests check_aa9480b84d91_38 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
