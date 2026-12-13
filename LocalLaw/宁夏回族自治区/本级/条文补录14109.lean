import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第四十三条（节选）　各级人民政府及住房城乡建设、自然资源等部门应当加强农村住房建设管理和服务，
正向行为及其限定核对
-/
def check_c19e42ea53c4_43 : Rule :=
  ⟨"各级人民政府及住房城乡建设、自然资源等部门", .duty, none, "加强", "农村住房建设管理和服务"⟩
theorem rule_c19e42ea53c4_43 (e : Evidence) :
    review check_c19e42ea53c4_43 e = .fulfilled ∨ review check_c19e42ea53c4_43 e = .exercised ∨
      review check_c19e42ea53c4_43 e = .prohibited ↔ occurred check_c19e42ea53c4_43 e :=
  event_iff check_c19e42ea53c4_43 e
example : tests check_c19e42ea53c4_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第十六条（节选）　托育机构应当符合国家托育服务相关标准和规范要求，
正向行为及其限定核对
-/
def check_d5e54530b5b8_16 : Rule :=
  ⟨"托育机构", .duty, none, "符合", "国家托育服务相关标准和规范要求"⟩
theorem rule_d5e54530b5b8_16 (e : Evidence) :
    review check_d5e54530b5b8_16 e = .fulfilled ∨ review check_d5e54530b5b8_16 e = .exercised ∨
      review check_d5e54530b5b8_16 e = .prohibited ↔ occurred check_d5e54530b5b8_16 e :=
  event_iff check_d5e54530b5b8_16 e
example : tests check_d5e54530b5b8_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第二十二条（节选）　在职工工资集体协商中，职工协商代表应当维护企业的正常生产、工作秩序，
正向行为及其限定核对
-/
def check_aa984d44aca1_22 : Rule :=
  ⟨"在职工工资集体协商中，职工协商代表", .duty, none, "维护", "企业的正常生产、工作秩序"⟩
theorem rule_aa984d44aca1_22 (e : Evidence) :
    review check_aa984d44aca1_22 e = .fulfilled ∨ review check_aa984d44aca1_22 e = .exercised ∨
      review check_aa984d44aca1_22 e = .prohibited ↔ occurred check_aa984d44aca1_22 e :=
  event_iff check_aa984d44aca1_22 e
example : tests check_aa984d44aca1_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第六十二条（节选）　制定与市场主体生产经营活动相关的地方性法规、政府规章、行政规范性文件，应当听取市场主体、行业协会商会的意见，
正向行为及其限定核对
-/
def check_5c38f80eb4a8_62 : Rule :=
  ⟨"制定与市场主体生产经营活动相关的地方性法规、政府规章、行政规范性文件，", .duty, none, "听取", "市场主体、行业协会商会的意见"⟩
theorem rule_5c38f80eb4a8_62 (e : Evidence) :
    review check_5c38f80eb4a8_62 e = .fulfilled ∨ review check_5c38f80eb4a8_62 e = .exercised ∨
      review check_5c38f80eb4a8_62 e = .prohibited ↔ occurred check_5c38f80eb4a8_62 e :=
  event_iff check_5c38f80eb4a8_62 e
example : tests check_5c38f80eb4a8_62 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第二十五条（节选）　用户应当加强用电设施的维护和管理，
正向行为及其限定核对
-/
def check_83a6481c4672_25 : Rule :=
  ⟨"用户", .duty, none, "加强", "用电设施的维护和管理"⟩
theorem rule_83a6481c4672_25 (e : Evidence) :
    review check_83a6481c4672_25 e = .fulfilled ∨ review check_83a6481c4672_25 e = .exercised ∨
      review check_83a6481c4672_25 e = .prohibited ↔ occurred check_83a6481c4672_25 e :=
  event_iff check_83a6481c4672_25 e
example : tests check_83a6481c4672_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第十二条（节选）　高等院校、研究开发机构等事业单位应当做好科技成果转化的管理、组织、协调和服务工作，
正向行为及其限定核对
-/
def check_5b27dbb86639_12 : Rule :=
  ⟨"高等院校、研究开发机构等事业单位", .duty, none, "做好", "科技成果转化的管理、组织、协调和服务工作"⟩
theorem rule_5b27dbb86639_12 (e : Evidence) :
    review check_5b27dbb86639_12 e = .fulfilled ∨ review check_5b27dbb86639_12 e = .exercised ∨
      review check_5b27dbb86639_12 e = .prohibited ↔ occurred check_5b27dbb86639_12 e :=
  event_iff check_5b27dbb86639_12 e
example : tests check_5b27dbb86639_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第十四条（节选）　公证机构应当建立业务、财务、资产、公证档案等管理制度，
正向行为及其限定核对
-/
def check_84a55c1379d8_14 : Rule :=
  ⟨"公证机构", .duty, none, "建立", "业务、财务、资产、公证档案等管理制度"⟩
theorem rule_84a55c1379d8_14 (e : Evidence) :
    review check_84a55c1379d8_14 e = .fulfilled ∨ review check_84a55c1379d8_14 e = .exercised ∨
      review check_84a55c1379d8_14 e = .prohibited ↔ occurred check_84a55c1379d8_14 e :=
  event_iff check_84a55c1379d8_14 e
example : tests check_84a55c1379d8_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第二十三条（节选）　在公路上不得擅自增设平面交叉道口，
禁止行为明示修饰语核对
-/
def check_1db3dfbe6d54_23 : Rule :=
  ⟨"在公路上", .ban, (some "擅自"), "增设", "平面交叉道口"⟩
theorem rule_1db3dfbe6d54_23 (e : Evidence) :
    review check_1db3dfbe6d54_23 e = .fulfilled ∨ review check_1db3dfbe6d54_23 e = .exercised ∨
      review check_1db3dfbe6d54_23 e = .prohibited ↔ occurred check_1db3dfbe6d54_23 e :=
  event_iff check_1db3dfbe6d54_23 e
example : tests check_1db3dfbe6d54_23 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第三十五条（节选）　养老机构用电、用水、用气、用热，应当执行居民生活类价格。
正向行为及其限定核对
-/
def check_89febef5e369_35 : Rule :=
  ⟨"养老机构用电、用水、用气、用热，", .duty, none, "执行", "居民生活类价格"⟩
theorem rule_89febef5e369_35 (e : Evidence) :
    review check_89febef5e369_35 e = .fulfilled ∨ review check_89febef5e369_35 e = .exercised ∨
      review check_89febef5e369_35 e = .prohibited ↔ occurred check_89febef5e369_35 e :=
  event_iff check_89febef5e369_35 e
example : tests check_89febef5e369_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区刑事被害人困难救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf07d19d1
原文节选
第四条（节选）　自治区人民政府财政部门应当安排一定的专项资金，
正向行为及其限定核对
-/
def check_9a9de5683408_4 : Rule :=
  ⟨"自治区人民政府财政部门", .duty, none, "安排", "一定的专项资金"⟩
theorem rule_9a9de5683408_4 (e : Evidence) :
    review check_9a9de5683408_4 e = .fulfilled ∨ review check_9a9de5683408_4 e = .exercised ∨
      review check_9a9de5683408_4 e = .prohibited ↔ occurred check_9a9de5683408_4 e :=
  event_iff check_9a9de5683408_4 e
example : tests check_9a9de5683408_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第二十六条（节选）　企业应当建立职工培训制度，
正向行为及其限定核对
-/
def check_5f8ced0e476d_26 : Rule :=
  ⟨"企业", .duty, none, "建立", "职工培训制度"⟩
theorem rule_5f8ced0e476d_26 (e : Evidence) :
    review check_5f8ced0e476d_26 e = .fulfilled ∨ review check_5f8ced0e476d_26 e = .exercised ∨
      review check_5f8ced0e476d_26 e = .prohibited ↔ occurred check_5f8ced0e476d_26 e :=
  event_iff check_5f8ced0e476d_26 e
example : tests check_5f8ced0e476d_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第二十三条（节选）　从事废旧电器电子产品、报废机动车、废电池、废轮胎、废塑料等再生利用的单位和个人，应当采取有效措施防止土壤污染，
正向行为及其限定核对
-/
def check_92d345c53998_23 : Rule :=
  ⟨"从事废旧电器电子产品、报废机动车、废电池、废轮胎、废塑料等再生利用的单位和个人，", .duty, none, "采取", "有效措施防止土壤污染"⟩
theorem rule_92d345c53998_23 (e : Evidence) :
    review check_92d345c53998_23 e = .fulfilled ∨ review check_92d345c53998_23 e = .exercised ∨
      review check_92d345c53998_23 e = .prohibited ↔ occurred check_92d345c53998_23 e :=
  event_iff check_92d345c53998_23 e
example : tests check_92d345c53998_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第九条（节选）　城市苗圃、花圃、草圃等生产绿地建设，应当适应本城市绿化建设的需要，
正向行为及其限定核对
-/
def check_b31bf001f97b_9 : Rule :=
  ⟨"城市苗圃、花圃、草圃等生产绿地建设，", .duty, none, "适应", "本城市绿化建设的需要"⟩
theorem rule_b31bf001f97b_9 (e : Evidence) :
    review check_b31bf001f97b_9 e = .fulfilled ∨ review check_b31bf001f97b_9 e = .exercised ∨
      review check_b31bf001f97b_9 e = .prohibited ↔ occurred check_b31bf001f97b_9 e :=
  event_iff check_b31bf001f97b_9 e
example : tests check_b31bf001f97b_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第二十八条（节选）　综合管廊运营单位应当建立安全管理制度，
正向行为及其限定核对
-/
def check_fbf0b50c0bdb_28 : Rule :=
  ⟨"综合管廊运营单位", .duty, none, "建立", "安全管理制度"⟩
theorem rule_fbf0b50c0bdb_28 (e : Evidence) :
    review check_fbf0b50c0bdb_28 e = .fulfilled ∨ review check_fbf0b50c0bdb_28 e = .exercised ∨
      review check_fbf0b50c0bdb_28 e = .prohibited ↔ occurred check_fbf0b50c0bdb_28 e :=
  event_iff check_fbf0b50c0bdb_28 e
example : tests check_fbf0b50c0bdb_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第三十五条（节选）　企业事业单位和其他生产经营者应当执行国家有关消耗臭氧层物质的生产、销售、使用和进出口管理规定，
正向行为及其限定核对
-/
def check_693667c12bda_35 : Rule :=
  ⟨"企业事业单位和其他生产经营者", .duty, none, "执行", "国家有关消耗臭氧层物质的生产、销售、使用和进出口管理规定"⟩
theorem rule_693667c12bda_35 (e : Evidence) :
    review check_693667c12bda_35 e = .fulfilled ∨ review check_693667c12bda_35 e = .exercised ∨
      review check_693667c12bda_35 e = .prohibited ↔ occurred check_693667c12bda_35 e :=
  event_iff check_693667c12bda_35 e
example : tests check_693667c12bda_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第三十八条（节选）　生态环境主管部门应当加强大气污染防治信息化建设，
正向行为及其限定核对
-/
def check_693667c12bda_38 : Rule :=
  ⟨"生态环境主管部门", .duty, none, "加强", "大气污染防治信息化建设"⟩
theorem rule_693667c12bda_38 (e : Evidence) :
    review check_693667c12bda_38 e = .fulfilled ∨ review check_693667c12bda_38 e = .exercised ∨
      review check_693667c12bda_38 e = .prohibited ↔ occurred check_693667c12bda_38 e :=
  event_iff check_693667c12bda_38 e
example : tests check_693667c12bda_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第七条（节选）　其他组织或者个人在对外经济、文化等合作、交流活动中不得接受附加的宗教条件。
禁止行为与对象同案核对
-/
def check_cb084507879e_7 : Rule :=
  ⟨"其他组织或者个人在对外经济、文化等合作、交流活动中", .ban, none, "接受", "附加的宗教条件"⟩
theorem rule_cb084507879e_7 (e : Evidence) :
    review check_cb084507879e_7 e = .fulfilled ∨ review check_cb084507879e_7 e = .exercised ∨
      review check_cb084507879e_7 e = .prohibited ↔ occurred check_cb084507879e_7 e :=
  event_iff check_cb084507879e_7 e
example : tests check_cb084507879e_7 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第五十八条（节选）　宗教活动场所应当申请开立单位银行结算账户，
正向行为及其限定核对
-/
def check_cb084507879e_58 : Rule :=
  ⟨"宗教活动场所", .duty, none, "申请", "开立单位银行结算账户"⟩
theorem rule_cb084507879e_58 (e : Evidence) :
    review check_cb084507879e_58 e = .fulfilled ∨ review check_cb084507879e_58 e = .exercised ∨
      review check_cb084507879e_58 e = .prohibited ↔ occurred check_cb084507879e_58 e :=
  event_iff check_cb084507879e_58 e
example : tests check_cb084507879e_58 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第六十六条（节选）　各级人民政府和行业主管部门应当落实宗教活动场所和宗教活动安全监管责任，
正向行为及其限定核对
-/
def check_cb084507879e_66 : Rule :=
  ⟨"各级人民政府和行业主管部门", .duty, none, "落实", "宗教活动场所和宗教活动安全监管责任"⟩
theorem rule_cb084507879e_66 (e : Evidence) :
    review check_cb084507879e_66 e = .fulfilled ∨ review check_cb084507879e_66 e = .exercised ∨
      review check_cb084507879e_66 e = .prohibited ↔ occurred check_cb084507879e_66 e :=
  event_iff check_cb084507879e_66 e
example : tests check_cb084507879e_66 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第十九条（节选）　农业投入品销售者应当建立进货查验制度，
正向行为及其限定核对
-/
def check_06422e514f3a_19 : Rule :=
  ⟨"农业投入品销售者", .duty, none, "建立", "进货查验制度"⟩
theorem rule_06422e514f3a_19 (e : Evidence) :
    review check_06422e514f3a_19 e = .fulfilled ∨ review check_06422e514f3a_19 e = .exercised ∨
      review check_06422e514f3a_19 e = .prohibited ↔ occurred check_06422e514f3a_19 e :=
  event_iff check_06422e514f3a_19 e
example : tests check_06422e514f3a_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39
原文节选
第二十三条（节选）　各级人民政府应当建立健全整治形式主义为基层减负长效机制，
正向行为及其限定核对
-/
def check_db5c74670888_23 : Rule :=
  ⟨"各级人民政府", .duty, none, "建立健全", "整治形式主义为基层减负长效机制"⟩
theorem rule_db5c74670888_23 (e : Evidence) :
    review check_db5c74670888_23 e = .fulfilled ∨ review check_db5c74670888_23 e = .exercised ∨
      review check_db5c74670888_23 e = .prohibited ↔ occurred check_db5c74670888_23 e :=
  event_iff check_db5c74670888_23 e
example : tests check_db5c74670888_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
原文节选
第一条（节选）　自治区行政区域内的国家机关、企业事业单位、群团组织和其他社会组织、村（居）民委员会、未成年人的监护人以及其他成年人，应当共同履行保护未成年人的责任。
正向行为及其限定核对
-/
def check_8c3e7e9b926d_1 : Rule :=
  ⟨"自治区行政区域内的国家机关、企业事业单位、群团组织和其他社会组织、村（居）民委员会、未成年人的监护人以及其他成年人，", .duty, (some "共同"), "履行", "保护未成年人的责任"⟩
theorem rule_8c3e7e9b926d_1 (e : Evidence) :
    review check_8c3e7e9b926d_1 e = .fulfilled ∨ review check_8c3e7e9b926d_1 e = .exercised ∨
      review check_8c3e7e9b926d_1 e = .prohibited ↔ occurred check_8c3e7e9b926d_1 e :=
  event_iff check_8c3e7e9b926d_1 e
example : tests check_8c3e7e9b926d_1 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第二十七条（节选）　县级人民政府农业农村、财政部门或者乡镇人民政府应当依法组织对村民委员会成员进行任期和离任经济责任审计，
正向行为及其限定核对
-/
def check_9726ff218fbc_27 : Rule :=
  ⟨"县级人民政府农业农村、财政部门或者乡镇人民政府", .duty, (some "依法"), "组织", "对村民委员会成员进行任期和离任经济责任审计"⟩
theorem rule_9726ff218fbc_27 (e : Evidence) :
    review check_9726ff218fbc_27 e = .fulfilled ∨ review check_9726ff218fbc_27 e = .exercised ∨
      review check_9726ff218fbc_27 e = .prohibited ↔ occurred check_9726ff218fbc_27 e :=
  event_iff check_9726ff218fbc_27 e
example : tests check_9726ff218fbc_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第三十六条（节选）　县级人民政府对生活困难的残疾职工，可以给予社会保险个人缴费部分的补贴；
可选行为及其限定核对
-/
def check_fba39083c630_36 : Rule :=
  ⟨"县级人民政府对生活困难的残疾职工，", .option, none, "给予", "社会保险个人缴费部分的补贴"⟩
theorem rule_fba39083c630_36 (e : Evidence) :
    review check_fba39083c630_36 e = .fulfilled ∨ review check_fba39083c630_36 e = .exercised ∨
      review check_fba39083c630_36 e = .prohibited ↔ occurred check_fba39083c630_36 e :=
  event_iff check_fba39083c630_36 e
example : tests check_fba39083c630_36 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第五条（节选）　各级人民政府应当加强对矿山安全工作的领导，
正向行为及其限定核对
-/
def check_0e915245e41b_5 : Rule :=
  ⟨"各级人民政府", .duty, none, "加强", "对矿山安全工作的领导"⟩
theorem rule_0e915245e41b_5 (e : Evidence) :
    review check_0e915245e41b_5 e = .fulfilled ∨ review check_0e915245e41b_5 e = .exercised ∨
      review check_0e915245e41b_5 e = .prohibited ↔ occurred check_0e915245e41b_5 e :=
  event_iff check_0e915245e41b_5 e
example : tests check_0e915245e41b_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a093f2373565
原文节选
第二十条（节选）　禁止利用红十字标志和名称牟利。
禁止行为与对象同案核对
-/
def check_e27477af83f1_20 : Rule :=
  ⟨"", .ban, none, "利用", "红十字标志和名称牟利"⟩
theorem rule_e27477af83f1_20 (e : Evidence) :
    review check_e27477af83f1_20 e = .fulfilled ∨ review check_e27477af83f1_20 e = .exercised ∨
      review check_e27477af83f1_20 e = .prohibited ↔ occurred check_e27477af83f1_20 e :=
  event_iff check_e27477af83f1_20 e
example : tests check_e27477af83f1_20 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第二十五条（节选）　家庭服务人员应当遵守家庭服务合同约定和职业规范，
正向行为及其限定核对
-/
def check_0a83b2fe9373_25 : Rule :=
  ⟨"家庭服务人员", .duty, none, "遵守", "家庭服务合同约定和职业规范"⟩
theorem rule_0a83b2fe9373_25 (e : Evidence) :
    review check_0a83b2fe9373_25 e = .fulfilled ∨ review check_0a83b2fe9373_25 e = .exercised ∨
      review check_0a83b2fe9373_25 e = .prohibited ↔ occurred check_0a83b2fe9373_25 e :=
  event_iff check_0a83b2fe9373_25 e
example : tests check_0a83b2fe9373_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第二十四条（节选）　文物主管部门应当建立岩画保护区定期巡查制度，
正向行为及其限定核对
-/
def check_67b64eb1b442_24 : Rule :=
  ⟨"文物主管部门", .duty, none, "建立", "岩画保护区定期巡查制度"⟩
theorem rule_67b64eb1b442_24 (e : Evidence) :
    review check_67b64eb1b442_24 e = .fulfilled ∨ review check_67b64eb1b442_24 e = .exercised ∨
      review check_67b64eb1b442_24 e = .prohibited ↔ occurred check_67b64eb1b442_24 e :=
  event_iff check_67b64eb1b442_24 e
example : tests check_67b64eb1b442_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第四十三条（节选）　建筑业企业应当建立健全劳动安全生产教育培训制度，
正向行为及其限定核对
-/
def check_270a545e5fe5_43 : Rule :=
  ⟨"建筑业企业", .duty, none, "建立健全", "劳动安全生产教育培训制度"⟩
theorem rule_270a545e5fe5_43 (e : Evidence) :
    review check_270a545e5fe5_43 e = .fulfilled ∨ review check_270a545e5fe5_43 e = .exercised ∨
      review check_270a545e5fe5_43 e = .prohibited ↔ occurred check_270a545e5fe5_43 e :=
  event_iff check_270a545e5fe5_43 e
example : tests check_270a545e5fe5_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第五十四条（节选）　住房城乡建设主管部门和其他有关部门应当建立受理检举、控告、投诉制度，
正向行为及其限定核对
-/
def check_270a545e5fe5_54 : Rule :=
  ⟨"住房城乡建设主管部门和其他有关部门", .duty, none, "建立", "受理检举、控告、投诉制度"⟩
theorem rule_270a545e5fe5_54 (e : Evidence) :
    review check_270a545e5fe5_54 e = .fulfilled ∨ review check_270a545e5fe5_54 e = .exercised ∨
      review check_270a545e5fe5_54 e = .prohibited ↔ occurred check_270a545e5fe5_54 e :=
  event_iff check_270a545e5fe5_54 e
example : tests check_270a545e5fe5_54 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第二十七条（节选）　建设工程造价咨询企业及其造价工程师应当严格执行工程建设标准、规范和造价依据，
正向行为及其限定核对
-/
def check_dc8ed44634e3_27 : Rule :=
  ⟨"建设工程造价咨询企业及其造价工程师", .duty, (some "严格"), "执行", "工程建设标准、规范和造价依据"⟩
theorem rule_dc8ed44634e3_27 (e : Evidence) :
    review check_dc8ed44634e3_27 e = .fulfilled ∨ review check_dc8ed44634e3_27 e = .exercised ∨
      review check_dc8ed44634e3_27 e = .prohibited ↔ occurred check_dc8ed44634e3_27 e :=
  event_iff check_dc8ed44634e3_27 e
example : tests check_dc8ed44634e3_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第四条（节选）　开展慈善活动，应当遵循合法、自愿、诚信、非营利的原则，
正向行为及其限定核对
-/
def check_7d1cdf90eea6_4 : Rule :=
  ⟨"开展慈善活动，", .duty, none, "遵循", "合法、自愿、诚信、非营利的原则"⟩
theorem rule_7d1cdf90eea6_4 (e : Evidence) :
    review check_7d1cdf90eea6_4 e = .fulfilled ∨ review check_7d1cdf90eea6_4 e = .exercised ∨
      review check_7d1cdf90eea6_4 e = .prohibited ↔ occurred check_7d1cdf90eea6_4 e :=
  event_iff check_7d1cdf90eea6_4 e
example : tests check_7d1cdf90eea6_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第八条（节选）　各级人民政府应当组织有关部门、单位，
正向行为及其限定核对
-/
def check_d4cfe08f06ad_8 : Rule :=
  ⟨"各级人民政府", .duty, none, "组织", "有关部门、单位"⟩
theorem rule_d4cfe08f06ad_8 (e : Evidence) :
    review check_d4cfe08f06ad_8 e = .fulfilled ∨ review check_d4cfe08f06ad_8 e = .exercised ∨
      review check_d4cfe08f06ad_8 e = .prohibited ↔ occurred check_d4cfe08f06ad_8 e :=
  event_iff check_d4cfe08f06ad_8 e
example : tests check_d4cfe08f06ad_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第三十四条（节选）　枸杞的制干、加工、贮存、运输以及使用的容器、设施设备、包装材料、防腐剂、添加剂等，应当符合相关法律、法规的规定和强制性技术规范。
正向行为及其限定核对
-/
def check_acb9fa39af93_34 : Rule :=
  ⟨"枸杞的制干、加工、贮存、运输以及使用的容器、设施设备、包装材料、防腐剂、添加剂等，", .duty, none, "符合", "相关法律、法规的规定和强制性技术规范"⟩
theorem rule_acb9fa39af93_34 (e : Evidence) :
    review check_acb9fa39af93_34 e = .fulfilled ∨ review check_acb9fa39af93_34 e = .exercised ∨
      review check_acb9fa39af93_34 e = .prohibited ↔ occurred check_acb9fa39af93_34 e :=
  event_iff check_acb9fa39af93_34 e
example : tests check_acb9fa39af93_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第二十一条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当建立健全档案安全工作机制，
正向行为及其限定核对
-/
def check_ebb54f093d10_21 : Rule :=
  ⟨"档案馆和机关、团体、企业事业单位以及其他组织", .duty, none, "建立健全", "档案安全工作机制"⟩
theorem rule_ebb54f093d10_21 (e : Evidence) :
    review check_ebb54f093d10_21 e = .fulfilled ∨ review check_ebb54f093d10_21 e = .exercised ∨
      review check_ebb54f093d10_21 e = .prohibited ↔ occurred check_ebb54f093d10_21 e :=
  event_iff check_ebb54f093d10_21 e
example : tests check_ebb54f093d10_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第四十四条（节选）　宗教团体、宗教院校和宗教活动场所应当开展铸牢中华民族共同体意识宣传教育，
正向行为及其限定核对
-/
def check_486237c3273b_44 : Rule :=
  ⟨"宗教团体、宗教院校和宗教活动场所", .duty, none, "开展", "铸牢中华民族共同体意识宣传教育"⟩
theorem rule_486237c3273b_44 (e : Evidence) :
    review check_486237c3273b_44 e = .fulfilled ∨ review check_486237c3273b_44 e = .exercised ∨
      review check_486237c3273b_44 e = .prohibited ↔ occurred check_486237c3273b_44 e :=
  event_iff check_486237c3273b_44 e
example : tests check_486237c3273b_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第四十八条（节选）　各级人民政府应当贯彻总体国家安全观，
正向行为及其限定核对
-/
def check_486237c3273b_48 : Rule :=
  ⟨"各级人民政府", .duty, none, "贯彻", "总体国家安全观"⟩
theorem rule_486237c3273b_48 (e : Evidence) :
    review check_486237c3273b_48 e = .fulfilled ∨ review check_486237c3273b_48 e = .exercised ∨
      review check_486237c3273b_48 e = .prohibited ↔ occurred check_486237c3273b_48 e :=
  event_iff check_486237c3273b_48 e
example : tests check_486237c3273b_48 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第十八条（节选）　气象台站对可能影响当地的干旱、大风、沙尘暴、寒潮、霜冻、冰雹、暴雨（雪）等灾害性天气，应当加强监测和预报，
正向行为及其限定核对
-/
def check_4f0ce48c8e81_18 : Rule :=
  ⟨"气象台站对可能影响当地的干旱、大风、沙尘暴、寒潮、霜冻、冰雹、暴雨（雪）等灾害性天气，", .duty, none, "加强", "监测和预报"⟩
theorem rule_4f0ce48c8e81_18 (e : Evidence) :
    review check_4f0ce48c8e81_18 e = .fulfilled ∨ review check_4f0ce48c8e81_18 e = .exercised ∨
      review check_4f0ce48c8e81_18 e = .prohibited ↔ occurred check_4f0ce48c8e81_18 e :=
  event_iff check_4f0ce48c8e81_18 e
example : tests check_4f0ce48c8e81_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第五条（节选）　各级人民政府应当建立健全清真食品监督管理机制，
正向行为及其限定核对
-/
def check_90ce0cc03161_5 : Rule :=
  ⟨"各级人民政府", .duty, none, "建立健全", "清真食品监督管理机制"⟩
theorem rule_90ce0cc03161_5 (e : Evidence) :
    review check_90ce0cc03161_5 e = .fulfilled ∨ review check_90ce0cc03161_5 e = .exercised ∨
      review check_90ce0cc03161_5 e = .prohibited ↔ occurred check_90ce0cc03161_5 e :=
  event_iff check_90ce0cc03161_5 e
example : tests check_90ce0cc03161_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第二十九条（节选）　利用湿地资源应当符合湿地保护规划，
正向行为及其限定核对
-/
def check_d54ad78be947_29 : Rule :=
  ⟨"利用湿地资源", .duty, none, "符合", "湿地保护规划"⟩
theorem rule_d54ad78be947_29 (e : Evidence) :
    review check_d54ad78be947_29 e = .fulfilled ∨ review check_d54ad78be947_29 e = .exercised ∨
      review check_d54ad78be947_29 e = .prohibited ↔ occurred check_d54ad78be947_29 e :=
  event_iff check_d54ad78be947_29 e
example : tests check_d54ad78be947_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第十四条（节选）　燃气经营企业应当具备符合国家规定的储气能力，
正向行为及其限定核对
-/
def check_31dd8a21a374_14 : Rule :=
  ⟨"燃气经营企业", .duty, none, "具备", "符合国家规定的储气能力"⟩
theorem rule_31dd8a21a374_14 (e : Evidence) :
    review check_31dd8a21a374_14 e = .fulfilled ∨ review check_31dd8a21a374_14 e = .exercised ∨
      review check_31dd8a21a374_14 e = .prohibited ↔ occurred check_31dd8a21a374_14 e :=
  event_iff check_31dd8a21a374_14 e
example : tests check_31dd8a21a374_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第二十九条（节选）　自治区人民政府应当组织有关部门或者委托专业机构，
正向行为及其限定核对
-/
def check_9caedf8acae3_29 : Rule :=
  ⟨"自治区人民政府", .duty, none, "组织", "有关部门或者委托专业机构"⟩
theorem rule_9caedf8acae3_29 (e : Evidence) :
    review check_9caedf8acae3_29 e = .fulfilled ∨ review check_9caedf8acae3_29 e = .exercised ∨
      review check_9caedf8acae3_29 e = .prohibited ↔ occurred check_9caedf8acae3_29 e :=
  event_iff check_9caedf8acae3_29 e
example : tests check_9caedf8acae3_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第二十一条（节选）　涉水产品经营单位应当建立进货查验制度，
正向行为及其限定核对
-/
def check_ab2880f1a728_21 : Rule :=
  ⟨"涉水产品经营单位", .duty, none, "建立", "进货查验制度"⟩
theorem rule_ab2880f1a728_21 (e : Evidence) :
    review check_ab2880f1a728_21 e = .fulfilled ∨ review check_ab2880f1a728_21 e = .exercised ∨
      review check_ab2880f1a728_21 e = .prohibited ↔ occurred check_ab2880f1a728_21 e :=
  event_iff check_ab2880f1a728_21 e
example : tests check_ab2880f1a728_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第十一条（节选）　自治区应当加强跨区域知识产权协同保护，
正向行为及其限定核对
-/
def check_34823ee79c50_11 : Rule :=
  ⟨"自治区", .duty, none, "加强", "跨区域知识产权协同保护"⟩
theorem rule_34823ee79c50_11 (e : Evidence) :
    review check_34823ee79c50_11 e = .fulfilled ∨ review check_34823ee79c50_11 e = .exercised ∨
      review check_34823ee79c50_11 e = .prohibited ↔ occurred check_34823ee79c50_11 e :=
  event_iff check_34823ee79c50_11 e
example : tests check_34823ee79c50_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第二十四条（节选）　人民检察院应当依法履行法律监督职能，
正向行为及其限定核对
-/
def check_34823ee79c50_24 : Rule :=
  ⟨"人民检察院", .duty, (some "依法"), "履行", "法律监督职能"⟩
theorem rule_34823ee79c50_24 (e : Evidence) :
    review check_34823ee79c50_24 e = .fulfilled ∨ review check_34823ee79c50_24 e = .exercised ∨
      review check_34823ee79c50_24 e = .prohibited ↔ occurred check_34823ee79c50_24 e :=
  event_iff check_34823ee79c50_24 e
example : tests check_34823ee79c50_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第五十一条（节选）　自治区人民政府及有关部门应当加强知识产权专业人才队伍建设，
正向行为及其限定核对
-/
def check_34823ee79c50_51 : Rule :=
  ⟨"自治区人民政府及有关部门", .duty, none, "加强", "知识产权专业人才队伍建设"⟩
theorem rule_34823ee79c50_51 (e : Evidence) :
    review check_34823ee79c50_51 e = .fulfilled ∨ review check_34823ee79c50_51 e = .exercised ∨
      review check_34823ee79c50_51 e = .prohibited ↔ occurred check_34823ee79c50_51 e :=
  event_iff check_34823ee79c50_51 e
example : tests check_34823ee79c50_51 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第五十二条（节选）　自治区负有知识产权管理职责的部门应当指导有关单位、行业组织对重点领域和关键环节的知识产权国际国内发展趋势和竞争态势进行分析研究，
正向行为及其限定核对
-/
def check_34823ee79c50_52 : Rule :=
  ⟨"自治区负有知识产权管理职责的部门", .duty, none, "指导", "有关单位、行业组织对重点领域和关键环节的知识产权国际国内发展趋势和竞争态势进行分析研究"⟩
theorem rule_34823ee79c50_52 (e : Evidence) :
    review check_34823ee79c50_52 e = .fulfilled ∨ review check_34823ee79c50_52 e = .exercised ∨
      review check_34823ee79c50_52 e = .prohibited ↔ occurred check_34823ee79c50_52 e :=
  event_iff check_34823ee79c50_52 e
example : tests check_34823ee79c50_52 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第八条（节选）　信用信息归集、共享、公示、查询、应用、修复和监督管理等活动，应当遵循合法、客观、必要的原则，
正向行为及其限定核对
-/
def check_54615066a49c_8 : Rule :=
  ⟨"信用信息归集、共享、公示、查询、应用、修复和监督管理等活动，", .duty, none, "遵循", "合法、客观、必要的原则"⟩
theorem rule_54615066a49c_8 (e : Evidence) :
    review check_54615066a49c_8 e = .fulfilled ∨ review check_54615066a49c_8 e = .exercised ∨
      review check_54615066a49c_8 e = .prohibited ↔ occurred check_54615066a49c_8 e :=
  event_iff check_54615066a49c_8 e
example : tests check_54615066a49c_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第二十六条（节选）　自治区、设区的市发展改革部门应当推进信用信息归集、共享、应用标准化、规范化建设，
正向行为及其限定核对
-/
def check_54615066a49c_26 : Rule :=
  ⟨"自治区、设区的市发展改革部门", .duty, none, "推进", "信用信息归集、共享、应用标准化、规范化建设"⟩
theorem rule_54615066a49c_26 (e : Evidence) :
    review check_54615066a49c_26 e = .fulfilled ∨ review check_54615066a49c_26 e = .exercised ∨
      review check_54615066a49c_26 e = .prohibited ↔ occurred check_54615066a49c_26 e :=
  event_iff check_54615066a49c_26 e
example : tests check_54615066a49c_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第六十条（节选）　信用服务机构及其从业人员归集、公示、共享、查询、应用信用信息，提供信用产品，应当符合国家和自治区有关信用服务行业规范，
正向行为及其限定核对
-/
def check_54615066a49c_60 : Rule :=
  ⟨"信用服务机构及其从业人员归集、公示、共享、查询、应用信用信息，提供信用产品，", .duty, none, "符合", "国家和自治区有关信用服务行业规范"⟩
theorem rule_54615066a49c_60 (e : Evidence) :
    review check_54615066a49c_60 e = .fulfilled ∨ review check_54615066a49c_60 e = .exercised ∨
      review check_54615066a49c_60 e = .prohibited ↔ occurred check_54615066a49c_60 e :=
  event_iff check_54615066a49c_60 e
example : tests check_54615066a49c_60 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第四十六条（节选）　自治区科学技术协会应当加强科普地图智慧服务，
正向行为及其限定核对
-/
def check_01dabb1abfae_46 : Rule :=
  ⟨"自治区科学技术协会", .duty, none, "加强", "科普地图智慧服务"⟩
theorem rule_01dabb1abfae_46 (e : Evidence) :
    review check_01dabb1abfae_46 e = .fulfilled ∨ review check_01dabb1abfae_46 e = .exercised ∨
      review check_01dabb1abfae_46 e = .prohibited ↔ occurred check_01dabb1abfae_46 e :=
  event_iff check_01dabb1abfae_46 e
example : tests check_01dabb1abfae_46 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第三十二条（节选）　必要时，可以设立现场指挥部，
可选行为及其限定核对
-/
def check_92ca26063da8_32 : Rule :=
  ⟨"必要时，", .option, none, "设立", "现场指挥部"⟩
theorem rule_92ca26063da8_32 (e : Evidence) :
    review check_92ca26063da8_32 e = .fulfilled ∨ review check_92ca26063da8_32 e = .exercised ∨
      review check_92ca26063da8_32 e = .prohibited ↔ occurred check_92ca26063da8_32 e :=
  event_iff check_92ca26063da8_32 e
example : tests check_92ca26063da8_32 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第十七条（节选）　承储地方政府粮食储备的企业或者其他组织应当建立健全内部管理制度，
正向行为及其限定核对
-/
def check_35c773aaf66f_17 : Rule :=
  ⟨"承储地方政府粮食储备的企业或者其他组织", .duty, none, "建立健全", "内部管理制度"⟩
theorem rule_35c773aaf66f_17 (e : Evidence) :
    review check_35c773aaf66f_17 e = .fulfilled ∨ review check_35c773aaf66f_17 e = .exercised ∨
      review check_35c773aaf66f_17 e = .prohibited ↔ occurred check_35c773aaf66f_17 e :=
  event_iff check_35c773aaf66f_17 e
example : tests check_35c773aaf66f_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第二十条（节选）　行政机关收到行政复议申请后，应当组织对行政处罚决定进行审查。
正向行为及其限定核对
-/
def check_df8f935d28cb_20 : Rule :=
  ⟨"行政机关收到行政复议申请后，", .duty, none, "组织", "对行政处罚决定进行审查"⟩
theorem rule_df8f935d28cb_20 (e : Evidence) :
    review check_df8f935d28cb_20 e = .fulfilled ∨ review check_df8f935d28cb_20 e = .exercised ∨
      review check_df8f935d28cb_20 e = .prohibited ↔ occurred check_df8f935d28cb_20 e :=
  event_iff check_df8f935d28cb_20 e
example : tests check_df8f935d28cb_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第九条（节选）　邮件、快件处理场所的设计、建设和改造，应当符合邮政通信和信息安全的设计、建设和改造标准；
正向行为及其限定核对
-/
def check_4014c059d9c5_9 : Rule :=
  ⟨"邮件、快件处理场所的设计、建设和改造，", .duty, none, "符合", "邮政通信和信息安全的设计、建设和改造标准"⟩
theorem rule_4014c059d9c5_9 (e : Evidence) :
    review check_4014c059d9c5_9 e = .fulfilled ∨ review check_4014c059d9c5_9 e = .exercised ∨
      review check_4014c059d9c5_9 e = .prohibited ↔ occurred check_4014c059d9c5_9 e :=
  event_iff check_4014c059d9c5_9 e
example : tests check_4014c059d9c5_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第二十二条（节选）　在洪水可能危及长城安全的地段，应当设置防洪坝、分洪槽等防洪设施。
正向行为及其限定核对
-/
def check_0653c7d0b8f3_22 : Rule :=
  ⟨"在洪水可能危及长城安全的地段，", .duty, none, "设置", "防洪坝、分洪槽等防洪设施"⟩
theorem rule_0653c7d0b8f3_22 (e : Evidence) :
    review check_0653c7d0b8f3_22 e = .fulfilled ∨ review check_0653c7d0b8f3_22 e = .exercised ∨
      review check_0653c7d0b8f3_22 e = .prohibited ↔ occurred check_0653c7d0b8f3_22 e :=
  event_iff check_0653c7d0b8f3_22 e
example : tests check_0653c7d0b8f3_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第三十六条（节选）　地震灾害发生后，自治区人民政府应当组织开展地震灾害损失调查评估，
正向行为及其限定核对
-/
def check_32d46db29ecb_36 : Rule :=
  ⟨"地震灾害发生后，自治区人民政府", .duty, none, "组织", "开展地震灾害损失调查评估"⟩
theorem rule_32d46db29ecb_36 (e : Evidence) :
    review check_32d46db29ecb_36 e = .fulfilled ∨ review check_32d46db29ecb_36 e = .exercised ∨
      review check_32d46db29ecb_36 e = .prohibited ↔ occurred check_32d46db29ecb_36 e :=
  event_iff check_32d46db29ecb_36 e
example : tests check_32d46db29ecb_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
