import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第四十条（节选）　按照保护规划要求，控制历史城区人口密度，通过流动人口积分管理、住房租赁管理和产业优化等措施，优化人口结构。
列明手段与对应事项核对
-/
def check_f0485f73fb01_40 : Rule :=
  ⟨"按照保护规划要求，控制历史城区人口密度，通过", ["流动人口积分管理", "住房租赁管理和产业优化"], "措施", "优化人口结构"⟩
theorem rule_f0485f73fb01_40 (e : Evidence) :
    review check_f0485f73fb01_40 e = .listed ↔ matched check_f0485f73fb01_40 e :=
  listed_iff check_f0485f73fb01_40 e
example : tests check_f0485f73fb01_40 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第四十六条（节选）　市、县级市（区）人民政府及其有关部门应当综合运用财政、金融、土地、人才、知识产权等措施，制定、组织实施推动人工智能发展的政策措施，
列明手段与对应事项核对
-/
def check_0bcad175eeac_46 : Rule :=
  ⟨"市、县级市（区）人民政府及其有关部门应当综合运用", ["财政", "金融", "土地", "人才", "知识产权"], "措施", "制定、组织实施推动人工智能发展的政策措施"⟩
theorem rule_0bcad175eeac_46 (e : Evidence) :
    review check_0bcad175eeac_46 e = .listed ↔ matched check_0bcad175eeac_46 e :=
  listed_iff check_0bcad175eeac_46 e
example : tests check_0bcad175eeac_46 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《苏州市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4
原文节选
第二十三条（节选）　市人民代表大会有关专门委员会或者常务委员会有关工作机构应当通过开展专项调研、召开现场会、进行工作成效评估等方式，督促有关机关、组织做好代表议案办理工作，
办理要求中的列举方式核对
-/
def check_7041f0cb600a_23 : Rule :=
  ⟨"市人民代表大会有关专门委员会或者常务委员会有关工作机构应当通过", ["开展专项调研", "召开现场会", "进行工作成效评估"], "方式", "督促有关机关、组织做好代表议案办理工作"⟩
theorem rule_7041f0cb600a_23 (e : Evidence) :
    review check_7041f0cb600a_23 e = .listed ↔ matched check_7041f0cb600a_23 e :=
  listed_iff check_7041f0cb600a_23 e
example : tests check_7041f0cb600a_23 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第四十条（节选）　涉及利用历史建筑的城市更新项目，在不影响历史文化核心价值且满足结构、消防安全等要求的基础上，依法可以通过加建、改建、增设设施等方式，适应现代生产生活需要。
可选手段及所属事项核对
-/
def check_58fa8103b34b_40 : Rule :=
  ⟨"涉及利用历史建筑的城市更新项目，在不影响历史文化核心价值且满足结构、消防安全等要求的基础上，依法可以通过", ["加建", "改建", "增设设施"], "方式", "适应现代生产生活需要"⟩
theorem rule_58fa8103b34b_40 (e : Evidence) :
    review check_58fa8103b34b_40 e = .listed ↔ matched check_58fa8103b34b_40 e :=
  listed_iff check_58fa8103b34b_40 e
example : tests check_58fa8103b34b_40 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《苏州市昆曲保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5eab406ba
原文节选
第八条（节选）　建立昆曲传承制度，明确传承单位和个人的权利、义务，并采取命名、授予称号、表彰奖励、资助扶持等方式，鼓励传承单位和个人依法开展传承活动。
列明手段与对应事项核对
-/
def check_32129975602c_8 : Rule :=
  ⟨"建立昆曲传承制度，明确传承单位和个人的权利、义务，并采取", ["命名", "授予称号", "表彰奖励", "资助扶持"], "方式", "鼓励传承单位和个人依法开展传承活动"⟩
theorem rule_32129975602c_8 (e : Evidence) :
    review check_32129975602c_8 e = .listed ↔ matched check_32129975602c_8 e :=
  listed_iff check_32129975602c_8 e
example : tests check_32129975602c_8 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第三十二条（节选）　本市鼓励大企业积极开放创新资源和应用场景，采取研发众包、大企业内部创业和构建企业生态圈等方式，推动大中小企业融通创新，
列明手段与对应事项核对
-/
def check_89dce6e46fe9_32 : Rule :=
  ⟨"本市鼓励大企业积极开放创新资源和应用场景，采取", ["研发众包", "大企业内部创业和构建企业生态圈"], "方式", "推动大中小企业融通创新"⟩
theorem rule_89dce6e46fe9_32 (e : Evidence) :
    review check_89dce6e46fe9_32 e = .listed ↔ matched check_89dce6e46fe9_32 e :=
  listed_iff check_89dce6e46fe9_32 e
example : tests check_89dce6e46fe9_32 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
