import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文节选
第三十九条（节选）　本条例所称特殊地段城墙，是指带有瓮城的城门或者城门遗址，带有山体的包山城墙，以及玄武湖、紫金山麓等地保存完整的护城河段城墙等。
本法规术语与完整定义的双向比对
-/
def check_36ace71d0dac_39 : Rule :=
  ⟨"特殊地段城墙", "带有瓮城的城门或者城门遗址，带有山体的包山城墙，以及玄武湖、紫金山麓等地保存完整的护城河段城墙等"⟩
theorem rule_36ace71d0dac_39 (e : Review) :
    assess check_36ace71d0dac_39 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_36ace71d0dac_39.term = .yes ∧
      ((e.description check_36ace71d0dac_39.meaning = .yes ∧ e.usage check_36ace71d0dac_39.term = .no) ∨
       (e.description check_36ace71d0dac_39.meaning = .no ∧ e.usage check_36ace71d0dac_39.term = .yes)) :=
  conflict_iff check_36ace71d0dac_39 e
example : tests check_36ace71d0dac_39 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南京市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f37e1a100afe
原文节选
第三条（节选）　本条例所称的体育经营活动，是指以国务院体育行政部门公布的体育项目为内容，以营利为目的，面向社会举办的体育健身、培训、竞赛等经营活动。
本法规术语与完整定义的双向比对
-/
def check_74cb355ed501_3 : Rule :=
  ⟨"体育经营活动", "以国务院体育行政部门公布的体育项目为内容，以营利为目的，面向社会举办的体育健身、培训、竞赛等经营活动"⟩
theorem rule_74cb355ed501_3 (e : Review) :
    assess check_74cb355ed501_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_74cb355ed501_3.term = .yes ∧
      ((e.description check_74cb355ed501_3.meaning = .yes ∧ e.usage check_74cb355ed501_3.term = .no) ∨
       (e.description check_74cb355ed501_3.meaning = .no ∧ e.usage check_74cb355ed501_3.term = .yes)) :=
  conflict_iff check_74cb355ed501_3 e
example : tests check_74cb355ed501_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文节选
第三条（节选）　本条例所称农村公路，是指纳入本市农村公路规划并按照国家技术标准修建的县道、乡道和村道。
本法规术语与完整定义的双向比对
-/
def check_a7603b28a18e_3 : Rule :=
  ⟨"农村公路", "纳入本市农村公路规划并按照国家技术标准修建的县道、乡道和村道"⟩
theorem rule_a7603b28a18e_3 (e : Review) :
    assess check_a7603b28a18e_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a7603b28a18e_3.term = .yes ∧
      ((e.description check_a7603b28a18e_3.meaning = .yes ∧ e.usage check_a7603b28a18e_3.term = .no) ∨
       (e.description check_a7603b28a18e_3.meaning = .no ∧ e.usage check_a7603b28a18e_3.term = .yes)) :=
  conflict_iff check_a7603b28a18e_3 e
example : tests check_a7603b28a18e_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
原文节选
第三十四条（节选）　本条例所称小型农田水利工程，是指设计灌溉面积一万亩以下的灌溉工程，控制除涝面积三万亩以下的排涝工程，大中型灌区末级渠系及量测水设施等配套建筑物，喷灌、微喷灌设施及其输水管道和首部，装机功率一千千瓦或者设计流量十立方米每秒以下的单座泵站或者泵站系统。
本法规术语与完整定义的双向比对
-/
def check_48671c1c494c_34 : Rule :=
  ⟨"小型农田水利工程", "设计灌溉面积一万亩以下的灌溉工程，控制除涝面积三万亩以下的排涝工程，大中型灌区末级渠系及量测水设施等配套建筑物，喷灌、微喷灌设施及其输水管道和首部，装机功率一千千瓦或者设计流量十立方米每秒以下的单座泵站或者泵站系统"⟩
theorem rule_48671c1c494c_34 (e : Review) :
    assess check_48671c1c494c_34 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_48671c1c494c_34.term = .yes ∧
      ((e.description check_48671c1c494c_34.meaning = .yes ∧ e.usage check_48671c1c494c_34.term = .no) ∨
       (e.description check_48671c1c494c_34.meaning = .no ∧ e.usage check_48671c1c494c_34.term = .yes)) :=
  conflict_iff check_48671c1c494c_34 e
example : tests check_48671c1c494c_34 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文节选
第二条（节选）　本条例所称教育督导，是指市、区人民政府和江北新区管理机构依法对教育工作及其相关工作进行的监督、检查、评估、指导等活动。
本法规术语与完整定义的双向比对
-/
def check_b2eec7f81bf0_2 : Rule :=
  ⟨"教育督导", "市、区人民政府和江北新区管理机构依法对教育工作及其相关工作进行的监督、检查、评估、指导等活动"⟩
theorem rule_b2eec7f81bf0_2 (e : Review) :
    assess check_b2eec7f81bf0_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b2eec7f81bf0_2.term = .yes ∧
      ((e.description check_b2eec7f81bf0_2.meaning = .yes ∧ e.usage check_b2eec7f81bf0_2.term = .no) ∨
       (e.description check_b2eec7f81bf0_2.meaning = .no ∧ e.usage check_b2eec7f81bf0_2.term = .yes)) :=
  conflict_iff check_b2eec7f81bf0_2 e
example : tests check_b2eec7f81bf0_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第三十八条（节选）　本条例所称乡村旅游，是指依托乡村自然风光、历史文化、民俗风情以及乡村生产生活等自然、人文资源，开展的观光游览、休闲度假、体验娱乐等特色旅游活动。
本法规术语与完整定义的双向比对
-/
def check_f4392cc579cb_38 : Rule :=
  ⟨"乡村旅游", "依托乡村自然风光、历史文化、民俗风情以及乡村生产生活等自然、人文资源，开展的观光游览、休闲度假、体验娱乐等特色旅游活动"⟩
theorem rule_f4392cc579cb_38 (e : Review) :
    assess check_f4392cc579cb_38 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f4392cc579cb_38.term = .yes ∧
      ((e.description check_f4392cc579cb_38.meaning = .yes ∧ e.usage check_f4392cc579cb_38.term = .no) ∨
       (e.description check_f4392cc579cb_38.meaning = .no ∧ e.usage check_f4392cc579cb_38.term = .yes)) :=
  conflict_iff check_f4392cc579cb_38 e
example : tests check_f4392cc579cb_38 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第六十六条（节选）　本条例所称的学校，是指各类普通小学、初等学校、中等学校，职业技术学校、特殊教育学校、专门学校，幼儿园、托儿所和其他教育机构。
本法规术语与完整定义的双向比对
-/
def check_5e2eff7eb2ce_66 : Rule :=
  ⟨"学校", "各类普通小学、初等学校、中等学校，职业技术学校、特殊教育学校、专门学校，幼儿园、托儿所和其他教育机构"⟩
theorem rule_5e2eff7eb2ce_66 (e : Review) :
    assess check_5e2eff7eb2ce_66 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5e2eff7eb2ce_66.term = .yes ∧
      ((e.description check_5e2eff7eb2ce_66.meaning = .yes ∧ e.usage check_5e2eff7eb2ce_66.term = .no) ∨
       (e.description check_5e2eff7eb2ce_66.meaning = .no ∧ e.usage check_5e2eff7eb2ce_66.term = .yes)) :=
  conflict_iff check_5e2eff7eb2ce_66 e
example : tests check_5e2eff7eb2ce_66 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第三十六条（节选）　本条例所称近亲属，是指捐献人的配偶、子女、父母、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女。
本法规术语与完整定义的双向比对
-/
def check_54df3155a453_36 : Rule :=
  ⟨"近亲属", "捐献人的配偶、子女、父母、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女"⟩
theorem rule_54df3155a453_36 (e : Review) :
    assess check_54df3155a453_36 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_54df3155a453_36.term = .yes ∧
      ((e.description check_54df3155a453_36.meaning = .yes ∧ e.usage check_54df3155a453_36.term = .no) ∨
       (e.description check_54df3155a453_36.meaning = .no ∧ e.usage check_54df3155a453_36.term = .yes)) :=
  conflict_iff check_54df3155a453_36 e
example : tests check_54df3155a453_36 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南京市防洪堤保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
原文节选
第三条（节选）　本条例所称防洪堤，是指具有抵御洪水功能的堤、防洪墙、坝及其配套的涵、闸、泵站等水工程。
本法规术语与完整定义的双向比对
-/
def check_4a06e3ccb353_3 : Rule :=
  ⟨"防洪堤", "具有抵御洪水功能的堤、防洪墙、坝及其配套的涵、闸、泵站等水工程"⟩
theorem rule_4a06e3ccb353_3 (e : Review) :
    assess check_4a06e3ccb353_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4a06e3ccb353_3.term = .yes ∧
      ((e.description check_4a06e3ccb353_3.meaning = .yes ∧ e.usage check_4a06e3ccb353_3.term = .no) ∨
       (e.description check_4a06e3ccb353_3.meaning = .no ∧ e.usage check_4a06e3ccb353_3.term = .yes)) :=
  conflict_iff check_4a06e3ccb353_3 e
example : tests check_4a06e3ccb353_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第二条（节选）　本条例所称台湾同胞投资者，是指来本市投资的台湾同胞在台湾地区的公司、企业、其他经济组织或者个人。
本法规术语与完整定义的双向比对
-/
def check_d2c817345546_2 : Rule :=
  ⟨"台湾同胞投资者", "来本市投资的台湾同胞在台湾地区的公司、企业、其他经济组织或者个人"⟩
theorem rule_d2c817345546_2 (e : Review) :
    assess check_d2c817345546_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d2c817345546_2.term = .yes ∧
      ((e.description check_d2c817345546_2.meaning = .yes ∧ e.usage check_d2c817345546_2.term = .no) ∨
       (e.description check_d2c817345546_2.meaning = .no ∧ e.usage check_d2c817345546_2.term = .yes)) :=
  conflict_iff check_d2c817345546_2 e
example : tests check_d2c817345546_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
