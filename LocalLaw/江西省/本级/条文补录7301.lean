import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《江西省厂务公开条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa3cb4b3b57
原文节选
第三条（节选）　本条例所称厂务公开，是指企业、事业单位和民办非企业单位依照本条例规定，通过一定的形式和程序，向职工公开本单位的厂务，接受职工监督的民主管理制度。
定义的属类与限定语核对
-/
def check_414b86f3c3b1_3 : Rule :=
  ⟨"厂务公开", "企业、事业单位和民办非企业单位依照本条例规定，通过一定的形式和程序，向职工公开本单位的厂务，接受职工监督", "民主管理制度", []⟩
theorem rule_414b86f3c3b1_3 (e : Evidence) :
    review check_414b86f3c3b1_3 e = .matched ↔ fits check_414b86f3c3b1_3 e :=
  matched_iff check_414b86f3c3b1_3 e
example : tests check_414b86f3c3b1_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999beed0875
原文节选
第二条（节选）　本条例所称古树，是指树龄在一百年以上的树木。
定义的属类与限定语核对
-/
def check_eebe8a9883e1_2 : Rule :=
  ⟨"古树", "树龄在一百年以上", "树木", []⟩
theorem rule_eebe8a9883e1_2 (e : Evidence) :
    review check_eebe8a9883e1_2 e = .matched ↔ fits check_eebe8a9883e1_2 e :=
  matched_iff check_eebe8a9883e1_2 e
example : tests check_eebe8a9883e1_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第三条（节选）　本条例所称司法鉴定，是指在诉讼活动中鉴定人运用科学技术或者专门知识对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见的活动。
定义的属类与限定语核对
-/
def check_f31bf9506cb9_3 : Rule :=
  ⟨"司法鉴定", "在诉讼活动中鉴定人运用科学技术或者专门知识对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见", "活动", []⟩
theorem rule_f31bf9506cb9_3 (e : Evidence) :
    review check_f31bf9506cb9_3 e = .matched ↔ fits check_f31bf9506cb9_3 e :=
  matched_iff check_f31bf9506cb9_3 e
example : tests check_f31bf9506cb9_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128071ad848de
原文节选
第三条（节选）　本条例所称规范性文件，是指本行政区域内涉及公民、法人和其他组织权利、义务，具有普遍约束力并可以反复适用的文件。
定义的属类与限定语核对
-/
def check_19dd859fe38f_3 : Rule :=
  ⟨"规范性文件", "本行政区域内涉及公民、法人和其他组织权利、义务，具有普遍约束力并可以反复适用", "文件", []⟩
theorem rule_19dd859fe38f_3 (e : Evidence) :
    review check_19dd859fe38f_3 e = .matched ↔ fits check_19dd859fe38f_3 e :=
  matched_iff check_19dd859fe38f_3 e
example : tests check_19dd859fe38f_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第三条（节选）　本办法所称农村土地，是指农民集体所有和国家所有依法由农民集体使用的耕地、园地、林地、草地、养殖水面，以及荒山、荒沟、荒丘、荒滩等依法用于农业的土地。
定义的属类与限定语核对
-/
def check_e091b4510f99_3 : Rule :=
  ⟨"农村土地", "农民集体所有和国家所有依法由农民集体使用的耕地、园地、林地、草地、养殖水面，以及荒山、荒沟、荒丘、荒滩等依法用于农业", "土地", []⟩
theorem rule_e091b4510f99_3 (e : Evidence) :
    review check_e091b4510f99_3 e = .matched ↔ fits check_e091b4510f99_3 e :=
  matched_iff check_e091b4510f99_3 e
example : tests check_e091b4510f99_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第二条（节选）　本办法所称老年人是指六十周岁以上的公民。
定义的属类与限定语核对
-/
def check_a0a3e8b3a550_2 : Rule :=
  ⟨"老年人", "六十周岁以上", "公民", []⟩
theorem rule_a0a3e8b3a550_2 (e : Evidence) :
    review check_a0a3e8b3a550_2 e = .matched ↔ fits check_a0a3e8b3a550_2 e :=
  matched_iff check_a0a3e8b3a550_2 e
example : tests check_a0a3e8b3a550_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文节选
第三十七条（节选）　本条例所称牯岭地区是指1996年九江市庐山区牯岭镇的行政区域范围。
定义的属类与限定语核对
-/
def check_7ccb75805a56_37 : Rule :=
  ⟨"牯岭地区", "1996年九江市庐山区牯岭镇", "行政区域范围", []⟩
theorem rule_7ccb75805a56_37 (e : Evidence) :
    review check_7ccb75805a56_37 e = .matched ↔ fits check_7ccb75805a56_37 e :=
  matched_iff check_7ccb75805a56_37 e
example : tests check_7ccb75805a56_37 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第三十七条（节选）　本条例所称适龄男性公民是指当年12月31日以前年满十八周岁至二十二周岁的男性公民。
定义的属类与限定语核对
-/
def check_b1f4b07838ae_37 : Rule :=
  ⟨"适龄男性公民", "当年12月31日以前年满十八周岁至二十二周岁", "男性公民", []⟩
theorem rule_b1f4b07838ae_37 (e : Evidence) :
    review check_b1f4b07838ae_37 e = .matched ↔ fits check_b1f4b07838ae_37 e :=
  matched_iff check_b1f4b07838ae_37 e
example : tests check_b1f4b07838ae_37 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第二条（节选）　本条例所称志愿服务，是指志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供的公益服务。
定义的属类与限定语核对
-/
def check_d543a621503f_2 : Rule :=
  ⟨"志愿服务", "志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供", "公益服务", []⟩
theorem rule_d543a621503f_2 (e : Evidence) :
    review check_d543a621503f_2 e = .matched ↔ fits check_d543a621503f_2 e :=
  matched_iff check_d543a621503f_2 e
example : tests check_d543a621503f_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第四条（节选）　本条例所称森林资源转让，是指森林资源所有权人或者使用权人将其可以依法转让的森林、林木的所有权或者使用权和林地的使用权，按照法定程序以有偿或者互换的方式转移给他人的行为。
定义的属类与限定语核对
-/
def check_9b197cccc512_4 : Rule :=
  ⟨"森林资源转让", "森林资源所有权人或者使用权人将其可以依法转让的森林、林木的所有权或者使用权和林地的使用权，按照法定程序以有偿或者互换的方式转移给他人", "行为", []⟩
theorem rule_9b197cccc512_4 (e : Evidence) :
    review check_9b197cccc512_4 e = .matched ↔ fits check_9b197cccc512_4 e :=
  matched_iff check_9b197cccc512_4 e
example : tests check_9b197cccc512_4 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第五十九条（节选）　本条例所称的重度残疾人是指残疾等级为一、二级的残疾人。
定义的属类与限定语核对
-/
def check_2d81521eaaf1_59 : Rule :=
  ⟨"重度残疾人", "残疾等级为一、二级", "残疾人", []⟩
theorem rule_2d81521eaaf1_59 (e : Evidence) :
    review check_2d81521eaaf1_59 e = .matched ↔ fits check_2d81521eaaf1_59 e :=
  matched_iff check_2d81521eaaf1_59 e
example : tests check_2d81521eaaf1_59 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第六十七条（节选）　本条例所称娱乐场所和经营服务场所，是指歌厅、舞厅、游戏厅、酒吧、网吧、旅馆、棋牌室、会所、俱乐部、桑拿房、美容美发室、足浴店等从事经营性娱乐或者服务活动的场所。
定义的属类与限定语核对
-/
def check_e7b1b9dea823_67 : Rule :=
  ⟨"娱乐场所和经营服务场所", "歌厅、舞厅、游戏厅、酒吧、网吧、旅馆、棋牌室、会所、俱乐部、桑拿房、美容美发室、足浴店等从事经营性娱乐或者服务活动", "场所", []⟩
theorem rule_e7b1b9dea823_67 (e : Evidence) :
    review check_e7b1b9dea823_67 e = .matched ↔ fits check_e7b1b9dea823_67 e :=
  matched_iff check_e7b1b9dea823_67 e
example : tests check_e7b1b9dea823_67 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第三条（节选）　本条例所称食品小作坊，是指有固定生产加工场所、生产加工条件简单、从业人员少、生产加工规模小，从事食品生产加工的个体经营者。
定义的属类与限定语核对
-/
def check_b335a1bc4d0c_3 : Rule :=
  ⟨"食品小作坊", "有固定生产加工场所、生产加工条件简单、从业人员少、生产加工规模小，从事食品生产加工", "个体经营者", []⟩
theorem rule_b335a1bc4d0c_3 (e : Evidence) :
    review check_b335a1bc4d0c_3 e = .matched ↔ fits check_b335a1bc4d0c_3 e :=
  matched_iff check_b335a1bc4d0c_3 e
example : tests check_b335a1bc4d0c_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
