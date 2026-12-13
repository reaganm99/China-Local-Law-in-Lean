import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第九条（节选）　对在中医药事业中做出突出贡献的组织和个人，按照国家和本市有关规定给予表彰、奖励。
明确转引的办理依据及事项
-/
def check_fe8bfe3d2452_9 : Rule :=
  ⟨"对在中医药事业中做出突出贡献的组织和个人，", "国家和本市有关规定", "给予表彰、奖励", .direct⟩
theorem rule_fe8bfe3d2452_9 (e : Evidence) :
    documented check_fe8bfe3d2452_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_fe8bfe3d2452_9.matter = .yes ∧
      e.identified check_fe8bfe3d2452_9.basis = .yes ∧ e.fits check_fe8bfe3d2452_9.matter check_fe8bfe3d2452_9.basis = .yes ∧
      condition check_fe8bfe3d2452_9.mode e = true ∧ e.performed check_fe8bfe3d2452_9.basis check_fe8bfe3d2452_9.action = .yes :=
  documented_iff check_fe8bfe3d2452_9 e
example : tests check_fe8bfe3d2452_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第二十三条（节选）　中小企业对其有权处分的土地使用权、房屋和生产设备、车辆等固定资产以及登记的无形资产，可以依法设定抵押、质押，有关部门应当按照规定办理登记手续。
明确转引的办理依据及事项
-/
def check_fd08311c2ccb_23 : Rule :=
  ⟨"中小企业对其有权处分的土地使用权、房屋和生产设备、车辆等固定资产以及登记的无形资产，可以依法设定抵押、质押，有关部门应当", "照规定", "办理登记手续", .direct⟩
theorem rule_fd08311c2ccb_23 (e : Evidence) :
    documented check_fd08311c2ccb_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_fd08311c2ccb_23.matter = .yes ∧
      e.identified check_fd08311c2ccb_23.basis = .yes ∧ e.fits check_fd08311c2ccb_23.matter check_fd08311c2ccb_23.basis = .yes ∧
      condition check_fd08311c2ccb_23.mode e = true ∧ e.performed check_fd08311c2ccb_23.basis check_fd08311c2ccb_23.action = .yes :=
  documented_iff check_fd08311c2ccb_23 e
example : tests check_fd08311c2ccb_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第八条（节选）　本市加强与其他省、自治区、直辖市的基本医疗保险合作，按照国家规定做好基本医疗保险关系转移接续、异地就医直接结算等有关工作。
明确转引的办理依据及事项
-/
def check_83ad3ddb4c04_8 : Rule :=
  ⟨"本市加强与其他省、自治区、直辖市的基本医疗保险合作，", "国家规定", "做好基本医疗保险关系转移接续、异地就医直接结算等有关工作", .direct⟩
theorem rule_83ad3ddb4c04_8 (e : Evidence) :
    documented check_83ad3ddb4c04_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_83ad3ddb4c04_8.matter = .yes ∧
      e.identified check_83ad3ddb4c04_8.basis = .yes ∧ e.fits check_83ad3ddb4c04_8.matter check_83ad3ddb4c04_8.basis = .yes ∧
      condition check_83ad3ddb4c04_8.mode e = true ∧ e.performed check_83ad3ddb4c04_8.basis check_83ad3ddb4c04_8.action = .yes :=
  documented_iff check_83ad3ddb4c04_8 e
example : tests check_83ad3ddb4c04_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第二十七条（节选）　基本医疗保险基金预算、决算草案的编制、审核和批准，依照法律和国务院规定执行。
明确转引的办理依据及事项
-/
def check_83ad3ddb4c04_27 : Rule :=
  ⟨"基本医疗保险基金预算、决算草案的编制、审核和批准，", "法律和国务院规定", "执行", .direct⟩
theorem rule_83ad3ddb4c04_27 (e : Evidence) :
    documented check_83ad3ddb4c04_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_83ad3ddb4c04_27.matter = .yes ∧
      e.identified check_83ad3ddb4c04_27.basis = .yes ∧ e.fits check_83ad3ddb4c04_27.matter check_83ad3ddb4c04_27.basis = .yes ∧
      condition check_83ad3ddb4c04_27.mode e = true ∧ e.performed check_83ad3ddb4c04_27.basis check_83ad3ddb4c04_27.action = .yes :=
  documented_iff check_83ad3ddb4c04_27 e
example : tests check_83ad3ddb4c04_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第九十六条（节选）　本条例规定的行政处罚，由市人民政府负有大气污染防治行政执法职责的部门根据公平公正、过罚相当的原则，制定行政处罚自由裁量基准，并向社会公布。
明确转引的办理依据及事项
-/
def check_9a0d228dba15_96 : Rule :=
  ⟨"本条例规定的行政处罚，由市人民政府负有大气污染防治行政执法职责的部门", "公平公正、过罚相当的原则", "制定行政处罚自由裁量基准，并向社会公布", .direct⟩
theorem rule_9a0d228dba15_96 (e : Evidence) :
    documented check_9a0d228dba15_96 e = true ↔ e.sameVersion = true ∧ e.inScope check_9a0d228dba15_96.matter = .yes ∧
      e.identified check_9a0d228dba15_96.basis = .yes ∧ e.fits check_9a0d228dba15_96.matter check_9a0d228dba15_96.basis = .yes ∧
      condition check_9a0d228dba15_96.mode e = true ∧ e.performed check_9a0d228dba15_96.basis check_9a0d228dba15_96.action = .yes :=
  documented_iff check_9a0d228dba15_96 e
example : tests check_9a0d228dba15_96 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第三十九条（节选）　宗教团体、宗教院校、宗教活动场所对依法占有的属于国家、集体所有的财产，依照法律和国家有关规定管理和使用；
明确转引的办理依据及事项
-/
def check_8b3b780d39d7_39 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所对依法占有的属于国家、集体所有的财产，", "法律和国家有关规定", "管理和使用", .direct⟩
theorem rule_8b3b780d39d7_39 (e : Evidence) :
    documented check_8b3b780d39d7_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_8b3b780d39d7_39.matter = .yes ∧
      e.identified check_8b3b780d39d7_39.basis = .yes ∧ e.fits check_8b3b780d39d7_39.matter check_8b3b780d39d7_39.basis = .yes ∧
      condition check_8b3b780d39d7_39.mode e = true ∧ e.performed check_8b3b780d39d7_39.basis check_8b3b780d39d7_39.action = .yes :=
  documented_iff check_8b3b780d39d7_39 e
example : tests check_8b3b780d39d7_39 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文节选
第二十条（节选）　役前教育的时间、内容、方式以及相关保障等按照市人民政府征兵办公室有关规定执行。
明确转引的办理依据及事项
-/
def check_944667664713_20 : Rule :=
  ⟨"役前教育的时间、内容、方式以及相关保障等", "市人民政府征兵办公室有关规定", "执行", .direct⟩
theorem rule_944667664713_20 (e : Evidence) :
    documented check_944667664713_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_944667664713_20.matter = .yes ∧
      e.identified check_944667664713_20.basis = .yes ∧ e.fits check_944667664713_20.matter check_944667664713_20.basis = .yes ∧
      condition check_944667664713_20.mode e = true ∧ e.performed check_944667664713_20.basis check_944667664713_20.action = .yes :=
  documented_iff check_944667664713_20 e
example : tests check_944667664713_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第十一条（节选）　市和区人民政府对预防未成年人犯罪工作有显著成绩的组织和个人，按照国家和本市有关规定给予表彰和奖励。
明确转引的办理依据及事项
-/
def check_7748fcb17c58_11 : Rule :=
  ⟨"市和区人民政府对预防未成年人犯罪工作有显著成绩的组织和个人，", "国家和本市有关规定", "给予表彰和奖励", .direct⟩
theorem rule_7748fcb17c58_11 (e : Evidence) :
    documented check_7748fcb17c58_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_7748fcb17c58_11.matter = .yes ∧
      e.identified check_7748fcb17c58_11.basis = .yes ∧ e.fits check_7748fcb17c58_11.matter check_7748fcb17c58_11.basis = .yes ∧
      condition check_7748fcb17c58_11.mode e = true ∧ e.performed check_7748fcb17c58_11.basis check_7748fcb17c58_11.action = .yes :=
  documented_iff check_7748fcb17c58_11 e
example : tests check_7748fcb17c58_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
