import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文节选
第十三条（节选）　乡、民族乡、镇的每届人民代表大会举行第一次会议时，由主席团在本级人民代表大会代表中提名并经代表大会会议通过的代表资格审查委员会，行使职权至本届人民代表大会任期届满为止。
所列场合的承办核对
-/
def check_4e7888ee4e7a_13 : Rule :=
  ⟨"乡、民族乡、镇的每届人民代表大会举行第一次会议时", .atOccasion, "主席团在本级人民代表大会代表中提名并经代表大会会议通过的代表资格审查委员会，行使职权至本届人民代表大会任期届满为止"⟩
theorem rule_4e7888ee4e7a_13 (e : Evidence) :
    review check_4e7888ee4e7a_13 e = .recorded ↔ e.scope check_4e7888ee4e7a_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4e7888ee4e7a_13 e = .yes ∧ e.office check_4e7888ee4e7a_13.handling = .yes ∧
      e.action check_4e7888ee4e7a_13.handling = .yes :=
  recorded_iff check_4e7888ee4e7a_13 e
example : tests check_4e7888ee4e7a_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

/- 《贵州省华侨捐赠公益事业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c36226043e
原文节选
第十五条（节选）　用于教育、文化、卫生、社会福利等公益事业的捐赠项目，由受益人使用、维修、管理。
明列事项的承办核对
-/
def check_003ff34e21d9_15 : Rule :=
  ⟨"用于教育、文化、卫生、社会福利等公益事业的捐赠项目", .matter, "受益人使用、维修、管理"⟩
theorem rule_003ff34e21d9_15 (e : Evidence) :
    review check_003ff34e21d9_15 e = .recorded ↔ e.scope check_003ff34e21d9_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_003ff34e21d9_15 e = .yes ∧ e.office check_003ff34e21d9_15.handling = .yes ∧
      e.action check_003ff34e21d9_15.handling = .yes :=
  recorded_iff check_003ff34e21d9_15 e
example : tests check_003ff34e21d9_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第五十四条（节选）　委托人或者当事人提供的鉴定材料失实或者虚假，造成鉴定错误的，由委托人或者当事人承担相应的法律责任。
明示前提的承办核对
-/
def check_7c4598d5db53_54 : Rule :=
  ⟨"委托人或者当事人提供的鉴定材料失实或者虚假，造成鉴定错误的", .ifCase, "委托人或者当事人承担相应的法律责任"⟩
theorem rule_7c4598d5db53_54 (e : Evidence) :
    review check_7c4598d5db53_54 e = .recorded ↔ e.scope check_7c4598d5db53_54.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7c4598d5db53_54 e = .yes ∧ e.office check_7c4598d5db53_54.handling = .yes ∧
      e.action check_7c4598d5db53_54.handling = .yes :=
  recorded_iff check_7c4598d5db53_54 e
example : tests check_7c4598d5db53_54 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第十五条（节选）　地方各级人民代表大会代表名额，由本级人民代表大会常务委员会或者本级选举委员会根据本行政区域所辖的下一级各行政区域或者各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配。
明列事项的承办核对
-/
def check_e5d95655f0a8_15 : Rule :=
  ⟨"地方各级人民代表大会代表名额", .matter, "本级人民代表大会常务委员会或者本级选举委员会根据本行政区域所辖的下一级各行政区域或者各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配"⟩
theorem rule_e5d95655f0a8_15 (e : Evidence) :
    review check_e5d95655f0a8_15 e = .recorded ↔ e.scope check_e5d95655f0a8_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e5d95655f0a8_15 e = .yes ∧ e.office check_e5d95655f0a8_15.handling = .yes ∧
      e.action check_e5d95655f0a8_15.handling = .yes :=
  recorded_iff check_e5d95655f0a8_15 e
example : tests check_e5d95655f0a8_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第七条（节选）　各级人民代表大会专门委员会个别副主任委员和部分委员的人选，由本级人大常委会主任会议在人大代表中提名，提请本级人大常委会任免。
明列事项的承办核对
-/
def check_9cd7689d1c35_7 : Rule :=
  ⟨"各级人民代表大会专门委员会个别副主任委员和部分委员的人选", .matter, "本级人大常委会主任会议在人大代表中提名，提请本级人大常委会任免"⟩
theorem rule_9cd7689d1c35_7 (e : Evidence) :
    review check_9cd7689d1c35_7 e = .recorded ↔ e.scope check_9cd7689d1c35_7.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9cd7689d1c35_7 e = .yes ∧ e.office check_9cd7689d1c35_7.handling = .yes ∧
      e.action check_9cd7689d1c35_7.handling = .yes :=
  recorded_iff check_9cd7689d1c35_7 e
example : tests check_9cd7689d1c35_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第九条（节选）　各级人民法院副院长、审判委员会委员、庭长、副庭长、审判员，由本级人民法院院长提请本级人大常委会任免。
明列事项的承办核对
-/
def check_9cd7689d1c35_9 : Rule :=
  ⟨"各级人民法院副院长、审判委员会委员、庭长、副庭长、审判员", .matter, "本级人民法院院长提请本级人大常委会任免"⟩
theorem rule_9cd7689d1c35_9 (e : Evidence) :
    review check_9cd7689d1c35_9 e = .recorded ↔ e.scope check_9cd7689d1c35_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9cd7689d1c35_9 e = .yes ∧ e.office check_9cd7689d1c35_9.handling = .yes ∧
      e.action check_9cd7689d1c35_9.handling = .yes :=
  recorded_iff check_9cd7689d1c35_9 e
example : tests check_9cd7689d1c35_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第十条（节选）　各级人民检察院副检察长、检察委员会委员、检察员，由本级人民检察院检察长提请本级人大常委会任免。
明列事项的承办核对
-/
def check_9cd7689d1c35_10 : Rule :=
  ⟨"各级人民检察院副检察长、检察委员会委员、检察员", .matter, "本级人民检察院检察长提请本级人大常委会任免"⟩
theorem rule_9cd7689d1c35_10 (e : Evidence) :
    review check_9cd7689d1c35_10 e = .recorded ↔ e.scope check_9cd7689d1c35_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9cd7689d1c35_10 e = .yes ∧ e.office check_9cd7689d1c35_10.handling = .yes ∧
      e.action check_9cd7689d1c35_10.handling = .yes :=
  recorded_iff check_9cd7689d1c35_10 e
example : tests check_9cd7689d1c35_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第十三条（节选）　各级人大常委会主任因为健康情况不能工作或者缺位的时候，由本级人大常委会在副主任中推选一人代理主任职务，直到主任恢复健康或者人民代表大会选出新的主任为止。
明列事项的承办核对
-/
def check_9cd7689d1c35_13 : Rule :=
  ⟨"各级人大常委会主任因为健康情况不能工作或者缺位的时候", .matter, "本级人大常委会在副主任中推选一人代理主任职务，直到主任恢复健康或者人民代表大会选出新的主任为止"⟩
theorem rule_9cd7689d1c35_13 (e : Evidence) :
    review check_9cd7689d1c35_13 e = .recorded ↔ e.scope check_9cd7689d1c35_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9cd7689d1c35_13 e = .yes ∧ e.office check_9cd7689d1c35_13.handling = .yes ∧
      e.action check_9cd7689d1c35_13.handling = .yes :=
  recorded_iff check_9cd7689d1c35_13 e
example : tests check_9cd7689d1c35_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第二十一条（节选）　各级人大常委会任命的国家机关工作人员，工作变动或者退休的，由原提请任命机关提请本级人大常委会免去其职务。
明示前提的承办核对
-/
def check_9cd7689d1c35_21 : Rule :=
  ⟨"各级人大常委会任命的国家机关工作人员，工作变动或者退休的", .ifCase, "原提请任命机关提请本级人大常委会免去其职务"⟩
theorem rule_9cd7689d1c35_21 (e : Evidence) :
    review check_9cd7689d1c35_21 e = .recorded ↔ e.scope check_9cd7689d1c35_21.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9cd7689d1c35_21 e = .yes ∧ e.office check_9cd7689d1c35_21.handling = .yes ∧
      e.action check_9cd7689d1c35_21.handling = .yes :=
  recorded_iff check_9cd7689d1c35_21 e
example : tests check_9cd7689d1c35_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第九条（节选）　居民委员会的选举经费，由县（市、区）人民政府和街道办事处给予适当补助。
明列事项的承办核对
-/
def check_4b702b7d787b_9 : Rule :=
  ⟨"居民委员会的选举经费", .matter, "县（市、区）人民政府和街道办事处给予适当补助"⟩
theorem rule_4b702b7d787b_9 (e : Evidence) :
    review check_4b702b7d787b_9 e = .recorded ↔ e.scope check_4b702b7d787b_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4b702b7d787b_9 e = .yes ∧ e.office check_4b702b7d787b_9.handling = .yes ∧
      e.action check_4b702b7d787b_9.handling = .yes :=
  recorded_iff check_4b702b7d787b_9 e
example : tests check_4b702b7d787b_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省夜郎湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aeda6ff15b5
原文节选
第十八条（节选）　夜郎湖水污染防治、水源保护、生态环境保护、法律法规宣传贯彻，由当地县、乡、镇人民政府分别负责，实行县、乡、镇长环境目标责任制。
明列事项的承办核对
-/
def check_af61c35e1ea6_18 : Rule :=
  ⟨"夜郎湖水污染防治、水源保护、生态环境保护、法律法规宣传贯彻", .matter, "当地县、乡、镇人民政府分别负责，实行县、乡、镇长环境目标责任制"⟩
theorem rule_af61c35e1ea6_18 (e : Evidence) :
    review check_af61c35e1ea6_18 e = .recorded ↔ e.scope check_af61c35e1ea6_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_af61c35e1ea6_18 e = .yes ∧ e.office check_af61c35e1ea6_18.handling = .yes ∧
      e.action check_af61c35e1ea6_18.handling = .yes :=
  recorded_iff check_af61c35e1ea6_18 e
example : tests check_af61c35e1ea6_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第十九条（节选）　调查委员会的组成人员，由本级人民代表大会主席团从本级人民代表大会代表中提名，全体会议通过。
明列事项的承办核对
-/
def check_e614d2d8eabb_19 : Rule :=
  ⟨"调查委员会的组成人员", .matter, "本级人民代表大会主席团从本级人民代表大会代表中提名，全体会议通过"⟩
theorem rule_e614d2d8eabb_19 (e : Evidence) :
    review check_e614d2d8eabb_19 e = .recorded ↔ e.scope check_e614d2d8eabb_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e614d2d8eabb_19 e = .yes ∧ e.office check_e614d2d8eabb_19.handling = .yes ∧
      e.action check_e614d2d8eabb_19.handling = .yes :=
  recorded_iff check_e614d2d8eabb_19 e
example : tests check_e614d2d8eabb_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第四十九条（节选）　县级以上的地方各级人民代表大会代表资格的终止，由代表资格审查委员会审查确认并报本级人民代表大会常务委员会予以公告。
明列事项的承办核对
-/
def check_e614d2d8eabb_49 : Rule :=
  ⟨"县级以上的地方各级人民代表大会代表资格的终止", .matter, "代表资格审查委员会审查确认并报本级人民代表大会常务委员会予以公告"⟩
theorem rule_e614d2d8eabb_49 (e : Evidence) :
    review check_e614d2d8eabb_49 e = .recorded ↔ e.scope check_e614d2d8eabb_49.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e614d2d8eabb_49 e = .yes ∧ e.office check_e614d2d8eabb_49.handling = .yes ∧
      e.action check_e614d2d8eabb_49.handling = .yes :=
  recorded_iff check_e614d2d8eabb_49 e
example : tests check_e614d2d8eabb_49 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文节选
第三条（节选）　居民委员会的设立、撤销、规模调整，由街道办事处提出，报不设区的市、市辖区的人民政府批准。
明列事项的承办核对
-/
def check_39e9a4982da2_3 : Rule :=
  ⟨"居民委员会的设立、撤销、规模调整", .matter, "街道办事处提出，报不设区的市、市辖区的人民政府批准"⟩
theorem rule_39e9a4982da2_3 (e : Evidence) :
    review check_39e9a4982da2_3 e = .recorded ↔ e.scope check_39e9a4982da2_3.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_39e9a4982da2_3 e = .yes ∧ e.office check_39e9a4982da2_3.handling = .yes ∧
      e.action check_39e9a4982da2_3.handling = .yes :=
  recorded_iff check_39e9a4982da2_3 e
example : tests check_39e9a4982da2_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文节选
第十条（节选）　市、州人民政府社会保险行政部门对工伤认定的管辖权发生争议时，由省人民政府社会保险行政部门在3日内指定管辖。
所列场合的承办核对
-/
def check_7494040a8b7c_10 : Rule :=
  ⟨"市、州人民政府社会保险行政部门对工伤认定的管辖权发生争议时", .atOccasion, "省人民政府社会保险行政部门在3日内指定管辖"⟩
theorem rule_7494040a8b7c_10 (e : Evidence) :
    review check_7494040a8b7c_10 e = .recorded ↔ e.scope check_7494040a8b7c_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7494040a8b7c_10 e = .yes ∧ e.office check_7494040a8b7c_10.handling = .yes ∧
      e.action check_7494040a8b7c_10.handling = .yes :=
  recorded_iff check_7494040a8b7c_10 e
example : tests check_7494040a8b7c_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第九条（节选）　村民委员会的选举经费，由县（市、区）和乡、民族乡、镇的人民政府给予适当补助。
明列事项的承办核对
-/
def check_62ffca8ef43f_9 : Rule :=
  ⟨"村民委员会的选举经费", .matter, "县（市、区）和乡、民族乡、镇的人民政府给予适当补助"⟩
theorem rule_62ffca8ef43f_9 (e : Evidence) :
    review check_62ffca8ef43f_9 e = .recorded ↔ e.scope check_62ffca8ef43f_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_62ffca8ef43f_9 e = .yes ∧ e.office check_62ffca8ef43f_9.handling = .yes ∧
      e.action check_62ffca8ef43f_9.handling = .yes :=
  recorded_iff check_62ffca8ef43f_9 e
example : tests check_62ffca8ef43f_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e2568447e
原文节选
第二十一条（节选）　对已获得爱国卫生荣誉称号的单位和个人，发现有弄虚作假或者水平明显下降的，由授予荣誉称号的单位或者上级爱卫会取消其荣誉称号。
明示前提的承办核对
-/
def check_75633743746a_21 : Rule :=
  ⟨"对已获得爱国卫生荣誉称号的单位和个人，发现有弄虚作假或者水平明显下降的", .ifCase, "授予荣誉称号的单位或者上级爱卫会取消其荣誉称号"⟩
theorem rule_75633743746a_21 (e : Evidence) :
    review check_75633743746a_21 e = .recorded ↔ e.scope check_75633743746a_21.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_75633743746a_21 e = .yes ∧ e.office check_75633743746a_21.handling = .yes ∧
      e.action check_75633743746a_21.handling = .yes :=
  recorded_iff check_75633743746a_21 e
example : tests check_75633743746a_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第九条（节选）　县级以上科协委员会闭会期间，由它选举产生的同级科协常务委员会领导工作。
所列场合的承办核对
-/
def check_bd5939e331e1_9 : Rule :=
  ⟨"县级以上科协委员会闭会期间", .atOccasion, "它选举产生的同级科协常务委员会领导工作"⟩
theorem rule_bd5939e331e1_9 (e : Evidence) :
    review check_bd5939e331e1_9 e = .recorded ↔ e.scope check_bd5939e331e1_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_bd5939e331e1_9 e = .yes ∧ e.office check_bd5939e331e1_9.handling = .yes ∧
      e.action check_bd5939e331e1_9.handling = .yes :=
  recorded_iff check_bd5939e331e1_9 e
example : tests check_bd5939e331e1_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

/- 《贵州省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d7a7c1cde
原文节选
第三十七条（节选）　实施价格干预措施情形消除后，由县级以上人民政府价格主管部门按照程序及时报经省人民政府批准，宣布解除价格干预措施。
所列节点之后的承办核对
-/
def check_4955515a8833_37 : Rule :=
  ⟨"实施价格干预措施情形消除后", .later, "县级以上人民政府价格主管部门按照程序及时报经省人民政府批准，宣布解除价格干预措施"⟩
theorem rule_4955515a8833_37 (e : Evidence) :
    review check_4955515a8833_37 e = .recorded ↔ e.scope check_4955515a8833_37.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4955515a8833_37 e = .yes ∧ e.office check_4955515a8833_37.handling = .yes ∧
      e.action check_4955515a8833_37.handling = .yes :=
  recorded_iff check_4955515a8833_37 e
example : tests check_4955515a8833_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第三十七条（节选）　依法认定的严重统计失信企业及其法定代表人、直接负责的主管人员和其他直接责任人员，由县级以上人民政府统计机构通过政府统计门户网站、企业信用信息公示平台等渠道向社会公示失信信息，并会同有关部门对失信企业和责任人员实施联合惩戒。
明列事项的承办核对
-/
def check_5cb2b48239ab_37 : Rule :=
  ⟨"依法认定的严重统计失信企业及其法定代表人、直接负责的主管人员和其他直接责任人员", .matter, "县级以上人民政府统计机构通过政府统计门户网站、企业信用信息公示平台等渠道向社会公示失信信息，并会同有关部门对失信企业和责任人员实施联合惩戒"⟩
theorem rule_5cb2b48239ab_37 (e : Evidence) :
    review check_5cb2b48239ab_37 e = .recorded ↔ e.scope check_5cb2b48239ab_37.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5cb2b48239ab_37 e = .yes ∧ e.office check_5cb2b48239ab_37.handling = .yes ∧
      e.action check_5cb2b48239ab_37.handling = .yes :=
  recorded_iff check_5cb2b48239ab_37 e
example : tests check_5cb2b48239ab_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第二十五条（节选）　义务植树所需苗木费、管护费，由林权所有单位自行解决。
明列事项的承办核对
-/
def check_e9f8a6ff89a5_25 : Rule :=
  ⟨"义务植树所需苗木费、管护费", .matter, "林权所有单位自行解决"⟩
theorem rule_e9f8a6ff89a5_25 (e : Evidence) :
    review check_e9f8a6ff89a5_25 e = .recorded ↔ e.scope check_e9f8a6ff89a5_25.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e9f8a6ff89a5_25 e = .yes ∧ e.office check_e9f8a6ff89a5_25.handling = .yes ∧
      e.action check_e9f8a6ff89a5_25.handling = .yes :=
  recorded_iff check_e9f8a6ff89a5_25 e
example : tests check_e9f8a6ff89a5_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第四十三条（节选）　县级以上人民代表大会或者其常务委员会关于预算、预算调整、决算的审查结果报告和决议、决定，由本级人民代表大会常务委员会于会议结束后20日内依法向社会公开。
明列事项的承办核对
-/
def check_143ab9313683_43 : Rule :=
  ⟨"县级以上人民代表大会或者其常务委员会关于预算、预算调整、决算的审查结果报告和决议、决定", .matter, "本级人民代表大会常务委员会于会议结束后20日内依法向社会公开"⟩
theorem rule_143ab9313683_43 (e : Evidence) :
    review check_143ab9313683_43 e = .recorded ↔ e.scope check_143ab9313683_43.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_143ab9313683_43 e = .yes ∧ e.office check_143ab9313683_43.handling = .yes ∧
      e.action check_143ab9313683_43.handling = .yes :=
  recorded_iff check_143ab9313683_43 e
example : tests check_143ab9313683_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
