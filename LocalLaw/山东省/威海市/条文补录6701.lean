import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第三十六条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_8dabf71afec6_36 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_8dabf71afec6_36 (e : Evidence) :
    review check_8dabf71afec6_36 e = .matched ↔ backed check_8dabf71afec6_36 e :=
  matched_iff check_8dabf71afec6_36 e
example : tests check_8dabf71afec6_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第六十四条（节选）　地方性法规应当明确规定施行日期。
同一记录办理事项核对
-/
def check_8dabf71afec6_64 : Rule :=
  ⟨"地方性法规应当", false, .actSpecify, "规定施行日期"⟩
theorem rule_8dabf71afec6_64 (e : Evidence) :
    review check_8dabf71afec6_64 e = .matched ↔ backed check_8dabf71afec6_64 e :=
  matched_iff check_8dabf71afec6_64 e
example : tests check_8dabf71afec6_64 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第二十条（节选）　市、区（县级市）人民政府应当划定城乡供水设施安全保护范围，
同一记录办理事项核对
-/
def check_0aad0ee87cbc_20 : Rule :=
  ⟨"市、区（县级市）人民政府应当", false, .actDemarcate, "城乡供水设施安全保护范围"⟩
theorem rule_0aad0ee87cbc_20 (e : Evidence) :
    review check_0aad0ee87cbc_20 e = .matched ↔ backed check_0aad0ee87cbc_20 e :=
  matched_iff check_0aad0ee87cbc_20 e
example : tests check_0aad0ee87cbc_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第九条（节选）　本市制定的地方性法规、政府规章应当提供外文译本。
同一记录办理事项核对
-/
def check_7ab13944d29f_9 : Rule :=
  ⟨"本市制定的地方性法规、政府规章应当", false, .actSupply, "外文译本"⟩
theorem rule_7ab13944d29f_9 (e : Evidence) :
    review check_7ab13944d29f_9 e = .matched ↔ backed check_7ab13944d29f_9 e :=
  matched_iff check_7ab13944d29f_9 e
example : tests check_7ab13944d29f_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第四十条（节选）　尚未公布为文物保护单位的北洋海军遗留建筑和英租威海卫时期遗存的英式建筑及其他有价值的历史建筑应当实施原址保护，
同一记录办理事项核对
-/
def check_aa6d0d64f364_40 : Rule :=
  ⟨"尚未公布为文物保护单位的北洋海军遗留建筑和英租威海卫时期遗存的英式建筑及其他有价值的历史建筑应当", false, .actApply, "原址保护"⟩
theorem rule_aa6d0d64f364_40 (e : Evidence) :
    review check_aa6d0d64f364_40 e = .matched ↔ backed check_aa6d0d64f364_40 e :=
  matched_iff check_aa6d0d64f364_40 e
example : tests check_aa6d0d64f364_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第四十六条（节选）　使用列入城市风貌保护名录的建筑物（群），应当遵循保护性利用和不改变原状的原则，
同一记录办理事项核对
-/
def check_aa6d0d64f364_46 : Rule :=
  ⟨"使用列入城市风貌保护名录的建筑物（群），应当", false, .actFollow, "保护性利用和不改变原状的原则"⟩
theorem rule_aa6d0d64f364_46 (e : Evidence) :
    review check_aa6d0d64f364_46 e = .matched ↔ backed check_aa6d0d64f364_46 e :=
  matched_iff check_aa6d0d64f364_46 e
example : tests check_aa6d0d64f364_46 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第十八条（节选）　老年人养老以居家为基础，老年人的子女以及其他依法负有赡养义务的人应当履行对老年人经济上供养、生活上照料和精神上慰藉的义务。
同一记录办理事项核对
-/
def check_f9d788f9021c_18 : Rule :=
  ⟨"老年人养老以居家为基础，老年人的子女以及其他依法负有赡养义务的人应当", false, .actFulfill, "对老年人经济上供养、生活上照料和精神上慰藉的义务"⟩
theorem rule_f9d788f9021c_18 (e : Evidence) :
    review check_f9d788f9021c_18 e = .matched ↔ backed check_f9d788f9021c_18 e :=
  matched_iff check_f9d788f9021c_18 e
example : tests check_f9d788f9021c_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第五十五条（节选）　市、区（县级市）民政部门应当建立养老服务评估制度，
同一记录办理事项核对
-/
def check_f9d788f9021c_55 : Rule :=
  ⟨"市、区（县级市）民政部门应当", false, .actBuild, "养老服务评估制度"⟩
theorem rule_f9d788f9021c_55 (e : Evidence) :
    review check_f9d788f9021c_55 e = .matched ↔ backed check_f9d788f9021c_55 e :=
  matched_iff check_f9d788f9021c_55 e
example : tests check_f9d788f9021c_55 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第二十八条（节选）　市、区（县级市）人民政府有关部门或者社会组织应当建立文明行为记录档案，
同一记录办理事项核对
-/
def check_7605d4e0e6dc_28 : Rule :=
  ⟨"市、区（县级市）人民政府有关部门或者社会组织应当", false, .actBuild, "文明行为记录档案"⟩
theorem rule_7605d4e0e6dc_28 (e : Evidence) :
    review check_7605d4e0e6dc_28 e = .matched ↔ backed check_7605d4e0e6dc_28 e :=
  matched_iff check_7605d4e0e6dc_28 e
example : tests check_7605d4e0e6dc_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第四十三条（节选）　市、区（县级市）精神文明建设工作机构应当设立不文明行为曝光平台，
同一记录办理事项核对
-/
def check_7605d4e0e6dc_43 : Rule :=
  ⟨"市、区（县级市）精神文明建设工作机构应当", false, .actCreate, "不文明行为曝光平台"⟩
theorem rule_7605d4e0e6dc_43 (e : Evidence) :
    review check_7605d4e0e6dc_43 e = .matched ↔ backed check_7605d4e0e6dc_43 e :=
  matched_iff check_7605d4e0e6dc_43 e
example : tests check_7605d4e0e6dc_43 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第八条（节选）　船舶、海上设施的所有人、经营人或者管理人应当建立健全海上交通安全生产、安全管理制度和措施，
同一记录办理事项核对
-/
def check_8fc48d1f0467_8 : Rule :=
  ⟨"船舶、海上设施的所有人、经营人或者管理人应当", false, .actBuildAndImprove, "海上交通安全生产、安全管理制度和措施"⟩
theorem rule_8fc48d1f0467_8 (e : Evidence) :
    review check_8fc48d1f0467_8 e = .matched ↔ backed check_8fc48d1f0467_8 e :=
  matched_iff check_8fc48d1f0467_8 e
example : tests check_8fc48d1f0467_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第十一条（节选）　编制海岸带保护专项规划应当遵循生态保护红线，
同一记录办理事项核对
-/
def check_329ec2c4b1d8_11 : Rule :=
  ⟨"编制海岸带保护专项规划应当", false, .actFollow, "生态保护红线"⟩
theorem rule_329ec2c4b1d8_11 (e : Evidence) :
    review check_329ec2c4b1d8_11 e = .matched ↔ backed check_329ec2c4b1d8_11 e :=
  matched_iff check_329ec2c4b1d8_11 e
example : tests check_329ec2c4b1d8_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第二十六条（节选）　公共休闲场所设立机关应当明确公共休闲场所管理单位，
同一记录办理事项核对
-/
def check_329ec2c4b1d8_26 : Rule :=
  ⟨"公共休闲场所设立机关应当", false, .actSpecify, "公共休闲场所管理单位"⟩
theorem rule_329ec2c4b1d8_26 (e : Evidence) :
    review check_329ec2c4b1d8_26 e = .matched ↔ backed check_329ec2c4b1d8_26 e :=
  matched_iff check_329ec2c4b1d8_26 e
example : tests check_329ec2c4b1d8_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第五十三条（节选）　市、县级市人民政府应当制定城市家具设置导则，
同一记录办理事项核对
-/
def check_a351da003a05_53 : Rule :=
  ⟨"市、县级市人民政府应当", false, .actMake, "城市家具设置导则"⟩
theorem rule_a351da003a05_53 (e : Evidence) :
    review check_a351da003a05_53 e = .matched ↔ backed check_a351da003a05_53 e :=
  matched_iff check_a351da003a05_53 e
example : tests check_a351da003a05_53 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第三条（节选）　市、区（县级市）人民政府应当落实水资源刚性约束制度，
同一记录办理事项核对
-/
def check_96c2df1d4fe3_3 : Rule :=
  ⟨"市、区（县级市）人民政府应当", false, .actImplement, "水资源刚性约束制度"⟩
theorem rule_96c2df1d4fe3_3 (e : Evidence) :
    review check_96c2df1d4fe3_3 e = .matched ↔ backed check_96c2df1d4fe3_3 e :=
  matched_iff check_96c2df1d4fe3_3 e
example : tests check_96c2df1d4fe3_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

end LocalLaw.Supplement
