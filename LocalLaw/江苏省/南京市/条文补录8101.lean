import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第十五条（节选）　市人民代表大会举行会议时，主席团、常务委员会、财经委员会、市人民政府，可以向市人民代表大会提出修改计划草案和预算草案的议案，
向字限定与同案行为核对
-/
def check_553514854e2c_15 : Rule :=
  ⟨"市人民代表大会举行会议时，主席团、常务委员会、财经委员会、市人民政府，", true, .toward, "市人民代表大会", "提出", "修改计划草案和预算草案的议案"⟩
theorem rule_553514854e2c_15 (e : Evidence) :
    review check_553514854e2c_15 e = .matched ↔ confirmed check_553514854e2c_15 e :=
  matched_iff check_553514854e2c_15 e
example : tests check_553514854e2c_15 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第五十五条（节选）　工商、税务、司法、质量技术监督等行政部门应当对技术转移服务机构加强监督、管理和服务，
对字限定与同案行为核对
-/
def check_69fd8b4c0f87_55 : Rule :=
  ⟨"工商、税务、司法、质量技术监督等行政部门", false, .regarding, "技术转移服务机构", "加强", "监督、管理和服务"⟩
theorem rule_69fd8b4c0f87_55 (e : Evidence) :
    review check_69fd8b4c0f87_55 e = .matched ↔ confirmed check_69fd8b4c0f87_55 e :=
  matched_iff check_69fd8b4c0f87_55 e
example : tests check_69fd8b4c0f87_55 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第十条（节选）　规划部门组织编制控制性详细规划应当与公共客运发展规划和公共客运设施控地规划相衔接，
与字限定与同案行为核对
-/
def check_ea838167428b_10 : Rule :=
  ⟨"规划部门组织编制控制性详细规划", false, .withParty, "公共客运发展规划和公共客运设施控地规划", "相衔接", ""⟩
theorem rule_ea838167428b_10 (e : Evidence) :
    review check_ea838167428b_10 e = .matched ↔ confirmed check_ea838167428b_10 e :=
  matched_iff check_ea838167428b_10 e
example : tests check_ea838167428b_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《南京市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b72195d92540f
原文节选
第七条（节选）　市人民政府应当与镇江市人民政府加强南朝陵墓石刻的协同保护，
与字限定与同案行为核对
-/
def check_d871679cdd1c_7 : Rule :=
  ⟨"市人民政府", false, .withParty, "镇江市人民政府", "加强", "南朝陵墓石刻的协同保护"⟩
theorem rule_d871679cdd1c_7 (e : Evidence) :
    review check_d871679cdd1c_7 e = .matched ↔ confirmed check_d871679cdd1c_7 e :=
  matched_iff check_d871679cdd1c_7 e
example : tests check_d871679cdd1c_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文节选
第二十六条（节选）　管理机关应当对最低生活保障对象家庭人口及收入变化情况进行定期核查，
对字限定与同案行为核对
-/
def check_70a9780dd790_26 : Rule :=
  ⟨"管理机关", false, .regarding, "最低生活保障对象家庭人口及收入变化情况", "进行", "定期核查"⟩
theorem rule_70a9780dd790_26 (e : Evidence) :
    review check_70a9780dd790_26 e = .matched ↔ confirmed check_70a9780dd790_26 e :=
  matched_iff check_70a9780dd790_26 e
example : tests check_70a9780dd790_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第四十一条（节选）　未成年人的父母在离婚诉讼中达成离婚调解协议的，人民法院应当对协议内容进行审查，
对字限定与同案行为核对
-/
def check_5e2eff7eb2ce_41 : Rule :=
  ⟨"未成年人的父母在离婚诉讼中达成离婚调解协议的，人民法院", false, .regarding, "协议内容", "进行", "审查"⟩
theorem rule_5e2eff7eb2ce_41 (e : Evidence) :
    review check_5e2eff7eb2ce_41 e = .matched ↔ confirmed check_5e2eff7eb2ce_41 e :=
  matched_iff check_5e2eff7eb2ce_41 e
example : tests check_5e2eff7eb2ce_41 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文节选
第十四条（节选）　玄武湖公园的灯光亮化应当与景区自然生态环境相协调。
与字限定与同案行为核对
-/
def check_9cf3b30dee67_14 : Rule :=
  ⟨"玄武湖公园的灯光亮化", false, .withParty, "景区自然生态环境", "相协调", ""⟩
theorem rule_9cf3b30dee67_14 (e : Evidence) :
    review check_9cf3b30dee67_14 e = .matched ↔ confirmed check_9cf3b30dee67_14 e :=
  matched_iff check_9cf3b30dee67_14 e
example : tests check_9cf3b30dee67_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第十八条（节选）　施工单位应当在交付使用前采取措施防止电梯被他人使用。
在字限定与同案行为核对
-/
def check_f55a0c3ff2b0_18 : Rule :=
  ⟨"施工单位", false, .setting, "交付使用前", "采取", "措施防止电梯被他人使用"⟩
theorem rule_f55a0c3ff2b0_18 (e : Evidence) :
    review check_f55a0c3ff2b0_18 e = .matched ↔ confirmed check_f55a0c3ff2b0_18 e :=
  matched_iff check_f55a0c3ff2b0_18 e
example : tests check_f55a0c3ff2b0_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文节选
第七条（节选）　本市应当与其他雨花英烈纪念地加强交流合作，
与字限定与同案行为核对
-/
def check_3cadbf8f573a_7 : Rule :=
  ⟨"本市", false, .withParty, "其他雨花英烈纪念地", "加强", "交流合作"⟩
theorem rule_3cadbf8f573a_7 (e : Evidence) :
    review check_3cadbf8f573a_7 e = .matched ↔ confirmed check_3cadbf8f573a_7 e :=
  matched_iff check_3cadbf8f573a_7 e
example : tests check_3cadbf8f573a_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文节选
第十二条（节选）　建（构）筑物布局、高度、体量、造型、色调等应当与雨花台烈士陵园整体环境相协调。
与字限定与同案行为核对
-/
def check_3cadbf8f573a_12 : Rule :=
  ⟨"建（构）筑物布局、高度、体量、造型、色调等", false, .withParty, "雨花台烈士陵园整体环境", "相协调", ""⟩
theorem rule_3cadbf8f573a_12 (e : Evidence) :
    review check_3cadbf8f573a_12 e = .matched ↔ confirmed check_3cadbf8f573a_12 e :=
  matched_iff check_3cadbf8f573a_12 e
example : tests check_3cadbf8f573a_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文节选
第三十三条（节选）　市、区党校（行政学院）、社会主义学院、雨花台干部学院等干部教育培训机构，应当将雨花英烈事迹与精神纳入课程安排和教学活动，
将字限定与同案行为核对
-/
def check_3cadbf8f573a_33 : Rule :=
  ⟨"市、区党校（行政学院）、社会主义学院、雨花台干部学院等干部教育培训机构，", false, .object, "雨花英烈事迹与精神", "纳入", "课程安排和教学活动"⟩
theorem rule_3cadbf8f573a_33 (e : Evidence) :
    review check_3cadbf8f573a_33 e = .matched ↔ confirmed check_3cadbf8f573a_33 e :=
  matched_iff check_3cadbf8f573a_33 e
example : tests check_3cadbf8f573a_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
