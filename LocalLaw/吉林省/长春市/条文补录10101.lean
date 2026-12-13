import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第三条（节选）　由市人大常委会任免的国家机关工作人员，在市人大常委会依法任免之前，不得到职、离职，不得对外公布。
并列禁止记录核对
-/
def check_ca8334b4bb06_3 : Rule :=
  ⟨"由市人大常委会任免的国家机关工作人员，在市人大常委会依法任免之前，", ["不得到职、离职", "不得对外公布"]⟩
theorem rule_ca8334b4bb06_3 (e : Evidence) :
    (review check_ca8334b4bb06_3 e = .noneOccurred ↔
      check_ca8334b4bb06_3.prohibitions ≠ [] ∧ e.scope check_ca8334b4bb06_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ca8334b4bb06_3.prohibitions, e.occurred s = .no) ∧
    (review check_ca8334b4bb06_3 e = .prohibitedSeen ↔
      check_ca8334b4bb06_3.prohibitions ≠ [] ∧ e.scope check_ca8334b4bb06_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ca8334b4bb06_3.prohibitions, e.occurred s = .yes) :=
  outcomes check_ca8334b4bb06_3 e
example : tests check_ca8334b4bb06_3 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第十五条（节选）　对政府性基金、涉企行政事业性收费、涉企保证金以及实行政府定价的经营服务性收费，实行目录清单管理并向社会公开，目录清单之外的费用和保证金，一律不得执行。
单项禁止记录核对
-/
def check_45549668c7df_15 : Rule :=
  ⟨"对政府性基金、涉企行政事业性收费、涉企保证金以及实行政府定价的经营服务性收费，实行目录清单管理并向社会公开，目录清单之外的费用和保证金，一律", ["不得执行"]⟩
theorem rule_45549668c7df_15 (e : Evidence) :
    (review check_45549668c7df_15 e = .noneOccurred ↔
      check_45549668c7df_15.prohibitions ≠ [] ∧ e.scope check_45549668c7df_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_45549668c7df_15.prohibitions, e.occurred s = .no) ∧
    (review check_45549668c7df_15 e = .prohibitedSeen ↔
      check_45549668c7df_15.prohibitions ≠ [] ∧ e.scope check_45549668c7df_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_45549668c7df_15.prohibitions, e.occurred s = .yes) :=
  outcomes check_45549668c7df_15 e
example : tests check_45549668c7df_15 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第六十五条（节选）　没有法律、法规依据的，政府规章和其他规范性文件不得设定减损经营主体权利或者增加其义务的规范，不得设置市场准入和退出条件，不得干预经营主体正常生产经营活动。
并列禁止记录核对
-/
def check_45549668c7df_65 : Rule :=
  ⟨"没有法律、法规依据的，政府规章和其他规范性文件", ["不得设定减损经营主体权利或者增加其义务的规范", "不得设置市场准入和退出条件", "不得干预经营主体正常生产经营活动"]⟩
theorem rule_45549668c7df_65 (e : Evidence) :
    (review check_45549668c7df_65 e = .noneOccurred ↔
      check_45549668c7df_65.prohibitions ≠ [] ∧ e.scope check_45549668c7df_65.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_45549668c7df_65.prohibitions, e.occurred s = .no) ∧
    (review check_45549668c7df_65 e = .prohibitedSeen ↔
      check_45549668c7df_65.prohibitions ≠ [] ∧ e.scope check_45549668c7df_65.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_45549668c7df_65.prohibitions, e.occurred s = .yes) :=
  outcomes check_45549668c7df_65 e
example : tests check_45549668c7df_65 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第六十八条（节选）　实施行政检查，不得妨碍经营主体正常的生产经营活动，不得索取或者收受财物，不得为单位和个人谋取利益。
并列禁止记录核对
-/
def check_45549668c7df_68 : Rule :=
  ⟨"实施行政检查，", ["不得妨碍经营主体正常的生产经营活动", "不得索取或者收受财物", "不得为单位和个人谋取利益"]⟩
theorem rule_45549668c7df_68 (e : Evidence) :
    (review check_45549668c7df_68 e = .noneOccurred ↔
      check_45549668c7df_68.prohibitions ≠ [] ∧ e.scope check_45549668c7df_68.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_45549668c7df_68.prohibitions, e.occurred s = .no) ∧
    (review check_45549668c7df_68 e = .prohibitedSeen ↔
      check_45549668c7df_68.prohibitions ≠ [] ∧ e.scope check_45549668c7df_68.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_45549668c7df_68.prohibitions, e.occurred s = .yes) :=
  outcomes check_45549668c7df_68 e
example : tests check_45549668c7df_68 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《长春市保护老年人合法权益条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443
原文节选
第十三条（节选）　保护老年人的婚姻自由，子女和其他人不得干涉。
单项禁止记录核对
-/
def check_80470668d3a0_13 : Rule :=
  ⟨"保护老年人的婚姻自由，子女和其他人", ["不得干涉"]⟩
theorem rule_80470668d3a0_13 (e : Evidence) :
    (review check_80470668d3a0_13 e = .noneOccurred ↔
      check_80470668d3a0_13.prohibitions ≠ [] ∧ e.scope check_80470668d3a0_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_80470668d3a0_13.prohibitions, e.occurred s = .no) ∧
    (review check_80470668d3a0_13 e = .prohibitedSeen ↔
      check_80470668d3a0_13.prohibitions ≠ [] ∧ e.scope check_80470668d3a0_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_80470668d3a0_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_80470668d3a0_13 e
example : tests check_80470668d3a0_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第十五条（节选）　经依法认定的保护对象不得擅自调整或者撤销。
单项禁止记录核对
-/
def check_f7ea3c4dc2b8_15 : Rule :=
  ⟨"经依法认定的保护对象", ["不得擅自调整或者撤销"]⟩
theorem rule_f7ea3c4dc2b8_15 (e : Evidence) :
    (review check_f7ea3c4dc2b8_15 e = .noneOccurred ↔
      check_f7ea3c4dc2b8_15.prohibitions ≠ [] ∧ e.scope check_f7ea3c4dc2b8_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f7ea3c4dc2b8_15.prohibitions, e.occurred s = .no) ∧
    (review check_f7ea3c4dc2b8_15 e = .prohibitedSeen ↔
      check_f7ea3c4dc2b8_15.prohibitions ≠ [] ∧ e.scope check_f7ea3c4dc2b8_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f7ea3c4dc2b8_15.prohibitions, e.occurred s = .yes) :=
  outcomes check_f7ea3c4dc2b8_15 e
example : tests check_f7ea3c4dc2b8_15 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文节选
第十二条（节选）　任何单位和个人未经法定程序，不得擅自对地名命名、更名和销名。
单项禁止记录核对
-/
def check_9a81fb0719e0_12 : Rule :=
  ⟨"任何单位和个人未经法定程序，", ["不得擅自对地名命名、更名和销名"]⟩
theorem rule_9a81fb0719e0_12 (e : Evidence) :
    (review check_9a81fb0719e0_12 e = .noneOccurred ↔
      check_9a81fb0719e0_12.prohibitions ≠ [] ∧ e.scope check_9a81fb0719e0_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9a81fb0719e0_12.prohibitions, e.occurred s = .no) ∧
    (review check_9a81fb0719e0_12 e = .prohibitedSeen ↔
      check_9a81fb0719e0_12.prohibitions ≠ [] ∧ e.scope check_9a81fb0719e0_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9a81fb0719e0_12.prohibitions, e.occurred s = .yes) :=
  outcomes check_9a81fb0719e0_12 e
example : tests check_9a81fb0719e0_12 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第二十二条（节选）　学校在录取学生时，除国家规定的特殊专业外，不得以性别为由拒绝录取女性或者提高对女性的录取标准。
单项禁止记录核对
-/
def check_9f45e7c83c59_22 : Rule :=
  ⟨"学校在录取学生时，除国家规定的特殊专业外，", ["不得以性别为由拒绝录取女性或者提高对女性的录取标准"]⟩
theorem rule_9f45e7c83c59_22 (e : Evidence) :
    (review check_9f45e7c83c59_22 e = .noneOccurred ↔
      check_9f45e7c83c59_22.prohibitions ≠ [] ∧ e.scope check_9f45e7c83c59_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9f45e7c83c59_22.prohibitions, e.occurred s = .no) ∧
    (review check_9f45e7c83c59_22 e = .prohibitedSeen ↔
      check_9f45e7c83c59_22.prohibitions ≠ [] ∧ e.scope check_9f45e7c83c59_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9f45e7c83c59_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_9f45e7c83c59_22 e
example : tests check_9f45e7c83c59_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第二十二条（节选）　每年的11月1日至翌年4月15日期间不得挖掘城市道路。
单项禁止记录核对
-/
def check_232aed0c9b24_22 : Rule :=
  ⟨"每年的11月1日至翌年4月15日期间", ["不得挖掘城市道路"]⟩
theorem rule_232aed0c9b24_22 (e : Evidence) :
    (review check_232aed0c9b24_22 e = .noneOccurred ↔
      check_232aed0c9b24_22.prohibitions ≠ [] ∧ e.scope check_232aed0c9b24_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_232aed0c9b24_22.prohibitions, e.occurred s = .no) ∧
    (review check_232aed0c9b24_22 e = .prohibitedSeen ↔
      check_232aed0c9b24_22.prohibitions ≠ [] ∧ e.scope check_232aed0c9b24_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_232aed0c9b24_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_232aed0c9b24_22 e
example : tests check_232aed0c9b24_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第三十七条（节选）　经批准销毁的档案，不得出卖或者挪作他用。
单项禁止记录核对
-/
def check_9ee2f44c6a15_37 : Rule :=
  ⟨"经批准销毁的档案，", ["不得出卖或者挪作他用"]⟩
theorem rule_9ee2f44c6a15_37 (e : Evidence) :
    (review check_9ee2f44c6a15_37 e = .noneOccurred ↔
      check_9ee2f44c6a15_37.prohibitions ≠ [] ∧ e.scope check_9ee2f44c6a15_37.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9ee2f44c6a15_37.prohibitions, e.occurred s = .no) ∧
    (review check_9ee2f44c6a15_37 e = .prohibitedSeen ↔
      check_9ee2f44c6a15_37.prohibitions ≠ [] ∧ e.scope check_9ee2f44c6a15_37.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9ee2f44c6a15_37.prohibitions, e.occurred s = .yes) :=
  outcomes check_9ee2f44c6a15_37 e
example : tests check_9ee2f44c6a15_37 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《长春市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816ec2c578b
原文节选
第四条（节选）　预算和预算调整方案一经批准，非经法定程序，不得改变。
单项禁止记录核对
-/
def check_977e3322a93b_4 : Rule :=
  ⟨"预算和预算调整方案一经批准，非经法定程序，", ["不得改变"]⟩
theorem rule_977e3322a93b_4 (e : Evidence) :
    (review check_977e3322a93b_4 e = .noneOccurred ↔
      check_977e3322a93b_4.prohibitions ≠ [] ∧ e.scope check_977e3322a93b_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_977e3322a93b_4.prohibitions, e.occurred s = .no) ∧
    (review check_977e3322a93b_4 e = .prohibitedSeen ↔
      check_977e3322a93b_4.prohibitions ≠ [] ∧ e.scope check_977e3322a93b_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_977e3322a93b_4.prohibitions, e.occurred s = .yes) :=
  outcomes check_977e3322a93b_4 e
example : tests check_977e3322a93b_4 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
