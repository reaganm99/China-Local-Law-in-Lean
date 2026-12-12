import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文节选
第六条（节选）　市、县（市、区）人民政府应当将六堡茶文化保护经费列入本级财政预算,设立六堡茶文化保护专项资金，用于支持茶种植基地建设、种质资源保护、文化传承和品牌保护等工作。
层级履行核对
-/
def check_679791455ea8_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将六堡茶文化保护经费列入本级财政预算,设立六堡茶文化保护专项资金，用于支持茶种植基地建设、种质资源保护、文化传承和品牌保护等工作"⟩
theorem rule_679791455ea8_6 (e : Evidence) :
    review check_679791455ea8_6 e = .differentLevel ↔
    (e check_679791455ea8_6).area = .yes ∧ ∃ k, (e check_679791455ea8_6).category = some k ∧
      k ∉ check_679791455ea8_6.named := other_level_iff check_679791455ea8_6 e
example : tests check_679791455ea8_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文节选
第十八条（节选）　市、县（市、区）人民政府应当落实国家优惠政策，发挥财政资金引导示范作用，带动各类投资主体投资建设和改造公益性农贸市场，建立公益性农贸市场运营机制。
层级履行核对
-/
def check_9ea75464c5aa_18 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "落实国家优惠政策，发挥财政资金引导示范作用，带动各类投资主体投资建设和改造公益性农贸市场，建立公益性农贸市场运营机制"⟩
theorem rule_9ea75464c5aa_18 (e : Evidence) :
    review check_9ea75464c5aa_18 e = .differentLevel ↔
    (e check_9ea75464c5aa_18).area = .yes ∧ ∃ k, (e check_9ea75464c5aa_18).category = some k ∧
      k ∉ check_9ea75464c5aa_18.named := other_level_iff check_9ea75464c5aa_18 e
example : tests check_9ea75464c5aa_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第十三条（节选）　市、县（市、区）人民政府及有关部门应当挖掘中共广西特委旧址、中共梧州地委旧址、大同酒店旧址等红色文化遗存资源，建设红色旅游景区、主题街区，开发红色旅游精品路线，培育红色研学旅游品牌，丰富红色旅游产品供给，推动与广西区内以及粤港澳大湾区等地区红色旅游景区的区域合作，打造点线面结合的红色旅游圈。
层级履行核对
-/
def check_45404e6a94eb_13 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "挖掘中共广西特委旧址、中共梧州地委旧址、大同酒店旧址等红色文化遗存资源，建设红色旅游景区、主题街区，开发红色旅游精品路线，培育红色研学旅游品牌，丰富红色旅游产品供给，推动与广西区内以及粤港澳大湾区等地区红色旅游景区的区域合作，打造点线面结合的红色旅游圈"⟩
theorem rule_45404e6a94eb_13 (e : Evidence) :
    review check_45404e6a94eb_13 e = .differentLevel ↔
    (e check_45404e6a94eb_13).area = .yes ∧ ∃ k, (e check_45404e6a94eb_13).category = some k ∧
      k ∉ check_45404e6a94eb_13.named := other_level_iff check_45404e6a94eb_13 e
example : tests check_45404e6a94eb_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第十四条（节选）　市、县（市、区）人民政府应当挖掘历史名人文化价值，讲好名人与梧州的历史事迹，开展文艺精品创作，创新名人文化展示载体与体验形式，推动名人故居打造文博艺术空间、文化驿站等新型公共文化空间，培育具有地方特色的名人文化旅游品牌。
层级履行核对
-/
def check_45404e6a94eb_14 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "挖掘历史名人文化价值，讲好名人与梧州的历史事迹，开展文艺精品创作，创新名人文化展示载体与体验形式，推动名人故居打造文博艺术空间、文化驿站等新型公共文化空间，培育具有地方特色的名人文化旅游品牌"⟩
theorem rule_45404e6a94eb_14 (e : Evidence) :
    review check_45404e6a94eb_14 e = .differentLevel ↔
    (e check_45404e6a94eb_14).area = .yes ∧ ∃ k, (e check_45404e6a94eb_14).category = some k ∧
      k ∉ check_45404e6a94eb_14.named := other_level_iff check_45404e6a94eb_14 e
example : tests check_45404e6a94eb_14 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第十七条（节选）　市、县（市、区）人民政府应当发挥体育品牌优势，鼓励开发多元化体育文化旅游产品，打造龙舟、狮舞、武术等传统文化特色体育项目，举办具有影响力的精品赛事，带动地方餐饮、住宿、娱乐、购物等消费业态，推动体育与文化、旅游、商贸等产业融合发展。
层级履行核对
-/
def check_45404e6a94eb_17 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "发挥体育品牌优势，鼓励开发多元化体育文化旅游产品，打造龙舟、狮舞、武术等传统文化特色体育项目，举办具有影响力的精品赛事，带动地方餐饮、住宿、娱乐、购物等消费业态，推动体育与文化、旅游、商贸等产业融合发展"⟩
theorem rule_45404e6a94eb_17 (e : Evidence) :
    review check_45404e6a94eb_17 e = .differentLevel ↔
    (e check_45404e6a94eb_17).area = .yes ∧ ∃ k, (e check_45404e6a94eb_17).category = some k ∧
      k ∉ check_45404e6a94eb_17.named := other_level_iff check_45404e6a94eb_17 e
example : tests check_45404e6a94eb_17 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第二十条（节选）　市、县（市、区）人民政府应当挖掘区域乡土文化内涵，因地制宜依法利用存量集体建设用地和闲置农房发展乡村旅游，发挥乡村生态、民风民俗、非遗技艺等特色资源优势，开发乡村旅游精品线路，丰富田园观光、农事体验等乡村文化旅游消费业态，推动乡村旅游与乡村振兴融合发展。
层级履行核对
-/
def check_45404e6a94eb_20 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "挖掘区域乡土文化内涵，因地制宜依法利用存量集体建设用地和闲置农房发展乡村旅游，发挥乡村生态、民风民俗、非遗技艺等特色资源优势，开发乡村旅游精品线路，丰富田园观光、农事体验等乡村文化旅游消费业态，推动乡村旅游与乡村振兴融合发展"⟩
theorem rule_45404e6a94eb_20 (e : Evidence) :
    review check_45404e6a94eb_20 e = .differentLevel ↔
    (e check_45404e6a94eb_20).area = .yes ∧ ∃ k, (e check_45404e6a94eb_20).category = some k ∧
      k ∉ check_45404e6a94eb_20.named := other_level_iff check_45404e6a94eb_20 e
example : tests check_45404e6a94eb_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当传承弘扬梧州特色美食文化，开发具有当地特色的餐饮项目，丰富岭南美食品种，推动餐饮行业与文化旅游融合发展。
层级履行核对
-/
def check_45404e6a94eb_21 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "传承弘扬梧州特色美食文化，开发具有当地特色的餐饮项目，丰富岭南美食品种，推动餐饮行业与文化旅游融合发展"⟩
theorem rule_45404e6a94eb_21 (e : Evidence) :
    review check_45404e6a94eb_21 e = .differentLevel ↔
    (e check_45404e6a94eb_21).area = .yes ∧ ∃ k, (e check_45404e6a94eb_21).category = some k ∧
      k ∉ check_45404e6a94eb_21.named := other_level_iff check_45404e6a94eb_21 e
example : tests check_45404e6a94eb_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
