import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第三十六条（节选）　市、县（市、区）人民政府及其有关部门应当积极营造非公有制经济组织健康成长环境，开展关爱非公有制经济人士活动，激励非公有制经济人士干事创业。
层级履行核对
-/
def check_9fe79acee7f5_36 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "积极营造非公有制经济组织健康成长环境，开展关爱非公有制经济人士活动，激励非公有制经济人士干事创业"⟩
theorem rule_9fe79acee7f5_36 (e : Evidence) :
    review check_9fe79acee7f5_36 e = .differentLevel ↔
    (e check_9fe79acee7f5_36).area = .yes ∧ ∃ k, (e check_9fe79acee7f5_36).category = some k ∧
      k ∉ check_9fe79acee7f5_36.named := other_level_iff check_9fe79acee7f5_36 e
example : tests check_9fe79acee7f5_36 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《温州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
原文节选
第六条（节选）　市、县（市、区）人民政府应当对儿童友好城市建设做出突出贡献的单位和个人，按照国家和省有关规定给予褒扬激励。
层级履行核对
-/
def check_004aaa24975e_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对儿童友好城市建设做出突出贡献的单位和个人，按照国家和省有关规定给予褒扬激励"⟩
theorem rule_004aaa24975e_6 (e : Evidence) :
    review check_004aaa24975e_6 e = .differentLevel ↔
    (e check_004aaa24975e_6).area = .yes ∧ ∃ k, (e check_004aaa24975e_6).category = some k ∧
      k ∉ check_004aaa24975e_6.named := other_level_iff check_004aaa24975e_6 e
example : tests check_004aaa24975e_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文节选
第十七条（节选）　市、县（市、区）人民政府应当在公共财政支出中统筹安排资金，保障文明行为促进工作的正常开展。
层级履行核对
-/
def check_32d176ff7408_17 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在公共财政支出中统筹安排资金，保障文明行为促进工作的正常开展"⟩
theorem rule_32d176ff7408_17 (e : Evidence) :
    review check_32d176ff7408_17 e = .differentLevel ↔
    (e check_32d176ff7408_17).area = .yes ∧ ∃ k, (e check_32d176ff7408_17).category = some k ∧
      k ∉ check_32d176ff7408_17.named := other_level_iff check_32d176ff7408_17 e
example : tests check_32d176ff7408_17 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当重视瓯柑保护发展人才的培育，在参加职称评定、工匠选拔上给予鼓励、支持。
层级履行核对
-/
def check_0c1985eb45d7_33 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "重视瓯柑保护发展人才的培育，在参加职称评定、工匠选拔上给予鼓励、支持"⟩
theorem rule_0c1985eb45d7_33 (e : Evidence) :
    review check_0c1985eb45d7_33 e = .differentLevel ↔
    (e check_0c1985eb45d7_33).area = .yes ∧ ∃ k, (e check_0c1985eb45d7_33).category = some k ∧
      k ∉ check_0c1985eb45d7_33.named := other_level_iff check_0c1985eb45d7_33 e
example : tests check_0c1985eb45d7_33 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《温州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971
原文节选
第四条（节选）　市、县（市、区）人民政府应当将青年发展纳入国民经济和社会发展规划纲要、计划以及城市发展战略，完善有利于青年发展的相关公共服务，推动形成多元化筹集和投入的青年发展经费保障机制。
层级履行核对
-/
def check_6ea74613f973_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将青年发展纳入国民经济和社会发展规划纲要、计划以及城市发展战略，完善有利于青年发展的相关公共服务，推动形成多元化筹集和投入的青年发展经费保障机制"⟩
theorem rule_6ea74613f973_4 (e : Evidence) :
    review check_6ea74613f973_4 e = .differentLevel ↔
    (e check_6ea74613f973_4).area = .yes ∧ ∃ k, (e check_6ea74613f973_4).category = some k ∧
      k ∉ check_6ea74613f973_4.named := other_level_iff check_6ea74613f973_4 e
example : tests check_6ea74613f973_4 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《温州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当发挥世界青年科学家峰会、世界温州人大会等平台优势，依托在外温州商会、海外侨团等，推动市内外、境内外青年群体互访交流，拓展青年国际视野。
层级履行核对
-/
def check_6ea74613f973_29 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "发挥世界青年科学家峰会、世界温州人大会等平台优势，依托在外温州商会、海外侨团等，推动市内外、境内外青年群体互访交流，拓展青年国际视野"⟩
theorem rule_6ea74613f973_29 (e : Evidence) :
    review check_6ea74613f973_29 e = .differentLevel ↔
    (e check_6ea74613f973_29).area = .yes ∧ ∃ k, (e check_6ea74613f973_29).category = some k ∧
      k ∉ check_6ea74613f973_29.named := other_level_iff check_6ea74613f973_29 e
example : tests check_6ea74613f973_29 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
