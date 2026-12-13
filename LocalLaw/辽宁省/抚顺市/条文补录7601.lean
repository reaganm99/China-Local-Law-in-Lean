import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《抚顺市体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87
原文节选
第十四条（节选）　经营者对参加体育活动的未成年人、老年人、残疾人，应当给予指导和保护。
正向行为及其限定核对
-/
def check_cb23beb2c0ac_14 : Rule :=
  ⟨"经营者对参加体育活动的未成年人、老年人、残疾人，", .duty, none, "给予", "指导和保护"⟩
theorem rule_cb23beb2c0ac_14 (e : Evidence) :
    review check_cb23beb2c0ac_14 e = .fulfilled ∨ review check_cb23beb2c0ac_14 e = .exercised ∨
      review check_cb23beb2c0ac_14 e = .prohibited ↔ occurred check_cb23beb2c0ac_14 e :=
  event_iff check_cb23beb2c0ac_14 e
example : tests check_cb23beb2c0ac_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第十二条（节选）　噪声敏感建筑物的隔声设计、检测、验收等应当符合环境通用规范、民用建筑隔声设计规范等相关标准要求，
正向行为及其限定核对
-/
def check_eddb072bf372_12 : Rule :=
  ⟨"噪声敏感建筑物的隔声设计、检测、验收等", .duty, none, "符合", "环境通用规范、民用建筑隔声设计规范等相关标准要求"⟩
theorem rule_eddb072bf372_12 (e : Evidence) :
    review check_eddb072bf372_12 e = .fulfilled ∨ review check_eddb072bf372_12 e = .exercised ∨
      review check_eddb072bf372_12 e = .prohibited ↔ occurred check_eddb072bf372_12 e :=
  event_iff check_eddb072bf372_12 e
example : tests check_eddb072bf372_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第三十三条（节选）　排放工业噪声的企业事业单位和其他生产经营者，应当依法取得排污许可证或者填报排污登记表。
正向行为及其限定核对
-/
def check_eddb072bf372_33 : Rule :=
  ⟨"排放工业噪声的企业事业单位和其他生产经营者，", .duty, (some "依法"), "取得", "排污许可证或者填报排污登记表"⟩
theorem rule_eddb072bf372_33 (e : Evidence) :
    review check_eddb072bf372_33 e = .fulfilled ∨ review check_eddb072bf372_33 e = .exercised ∨
      review check_eddb072bf372_33 e = .prohibited ↔ occurred check_eddb072bf372_33 e :=
  event_iff check_eddb072bf372_33 e
example : tests check_eddb072bf372_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《抚顺市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097
原文节选
第五条（节选）　地方铁路发展建设规划应当纳入城乡总体规划和土地利用总体规划。
正向行为及其限定核对
-/
def check_970e82d344b8_5 : Rule :=
  ⟨"地方铁路发展建设规划", .duty, none, "纳入", "城乡总体规划和土地利用总体规划"⟩
theorem rule_970e82d344b8_5 (e : Evidence) :
    review check_970e82d344b8_5 e = .fulfilled ∨ review check_970e82d344b8_5 e = .exercised ∨
      review check_970e82d344b8_5 e = .prohibited ↔ occurred check_970e82d344b8_5 e :=
  event_iff check_970e82d344b8_5 e
example : tests check_970e82d344b8_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文节选
第八条（节选）　城市市容责任人应当保证责任区内的建筑物、构筑物及其他设施、场地符合城市容貌标准，
正向行为及其限定核对
-/
def check_f03b27fc5762_8 : Rule :=
  ⟨"城市市容责任人", .duty, none, "保证", "责任区内的建筑物、构筑物及其他设施、场地符合城市容貌标准"⟩
theorem rule_f03b27fc5762_8 (e : Evidence) :
    review check_f03b27fc5762_8 e = .fulfilled ∨ review check_f03b27fc5762_8 e = .exercised ∨
      review check_f03b27fc5762_8 e = .prohibited ↔ occurred check_f03b27fc5762_8 e :=
  event_iff check_f03b27fc5762_8 e
example : tests check_f03b27fc5762_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文节选
第二十一条（节选）　在市区地面上设置的市政设施，应当符合有关设置规范并保持安全、整洁、完好，
正向行为及其限定核对
-/
def check_f03b27fc5762_21 : Rule :=
  ⟨"在市区地面上设置的市政设施，", .duty, none, "符合", "有关设置规范并保持安全、整洁、完好"⟩
theorem rule_f03b27fc5762_21 (e : Evidence) :
    review check_f03b27fc5762_21 e = .fulfilled ∨ review check_f03b27fc5762_21 e = .exercised ∨
      review check_f03b27fc5762_21 e = .prohibited ↔ occurred check_f03b27fc5762_21 e :=
  event_iff check_f03b27fc5762_21 e
example : tests check_f03b27fc5762_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第五条（节选）　一切单位和个人都应当维护城市环境卫生，
正向行为及其限定核对
-/
def check_06e405dce61d_5 : Rule :=
  ⟨"一切单位和个人都", .duty, none, "维护", "城市环境卫生"⟩
theorem rule_06e405dce61d_5 (e : Evidence) :
    review check_06e405dce61d_5 e = .fulfilled ∨ review check_06e405dce61d_5 e = .exercised ∨
      review check_06e405dce61d_5 e = .prohibited ↔ occurred check_06e405dce61d_5 e :=
  event_iff check_06e405dce61d_5 e
example : tests check_06e405dce61d_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第十六条（节选）　清扫保洁必须达到环境卫生质量标准，
正向行为及其限定核对
-/
def check_06e405dce61d_16 : Rule :=
  ⟨"清扫保洁", .duty, none, "达到", "环境卫生质量标准"⟩
theorem rule_06e405dce61d_16 (e : Evidence) :
    review check_06e405dce61d_16 e = .fulfilled ∨ review check_06e405dce61d_16 e = .exercised ∨
      review check_06e405dce61d_16 e = .prohibited ↔ occurred check_06e405dce61d_16 e :=
  event_iff check_06e405dce61d_16 e
example : tests check_06e405dce61d_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文节选
第六条（节选）　城市道路的新建、改建、扩建，应当纳入城市总体规划以及国民经济和社会发展年度计划。
正向行为及其限定核对
-/
def check_2a502540e6cd_6 : Rule :=
  ⟨"城市道路的新建、改建、扩建，", .duty, none, "纳入", "城市总体规划以及国民经济和社会发展年度计划"⟩
theorem rule_2a502540e6cd_6 (e : Evidence) :
    review check_2a502540e6cd_6 e = .fulfilled ∨ review check_2a502540e6cd_6 e = .exercised ∨
      review check_2a502540e6cd_6 e = .prohibited ↔ occurred check_2a502540e6cd_6 e :=
  event_iff check_2a502540e6cd_6 e
example : tests check_2a502540e6cd_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文节选
第十八条（节选）　禁止使用报废、擅自改装、未经检测或者检测不合格等不符合国家标准、行业标准的车辆或者其他不符合客运出租汽车管理要求的车辆从事经营。
禁止行为与对象同案核对
-/
def check_b84f5c8a54a7_18 : Rule :=
  ⟨"", .ban, none, "使用", "报废、擅自改装、未经检测或者检测不合格等不符合国家标准、行业标准的车辆或者其他不符合客运出租汽车管理要求的车辆从事经营"⟩
theorem rule_b84f5c8a54a7_18 (e : Evidence) :
    review check_b84f5c8a54a7_18 e = .fulfilled ∨ review check_b84f5c8a54a7_18 e = .exercised ∨
      review check_b84f5c8a54a7_18 e = .prohibited ↔ occurred check_b84f5c8a54a7_18 e :=
  event_iff check_b84f5c8a54a7_18 e
example : tests check_b84f5c8a54a7_18 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《抚顺市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8
原文节选
第六条（节选）　市、县（区）人民政府对表现突出的志愿服务组织、志愿者及对志愿服务事业做出突出贡献的组织和个人应当给予表彰和奖励。
正向行为及其限定核对
-/
def check_50f6d1ab0b4c_6 : Rule :=
  ⟨"市、县（区）人民政府对表现突出的志愿服务组织、志愿者及对志愿服务事业做出突出贡献的组织和个人", .duty, none, "给予", "表彰和奖励"⟩
theorem rule_50f6d1ab0b4c_6 (e : Evidence) :
    review check_50f6d1ab0b4c_6 e = .fulfilled ∨ review check_50f6d1ab0b4c_6 e = .exercised ∨
      review check_50f6d1ab0b4c_6 e = .prohibited ↔ occurred check_50f6d1ab0b4c_6 e :=
  event_iff check_50f6d1ab0b4c_6 e
example : tests check_50f6d1ab0b4c_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《抚顺市技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f645763698
原文节选
第十七条（节选）　单位取得的技术交易和技术交易服务的收入应当纳入本单位财务管理，
正向行为及其限定核对
-/
def check_c890c1d4b3fe_17 : Rule :=
  ⟨"单位取得的技术交易和技术交易服务的收入", .duty, none, "纳入", "本单位财务管理"⟩
theorem rule_c890c1d4b3fe_17 (e : Evidence) :
    review check_c890c1d4b3fe_17 e = .fulfilled ∨ review check_c890c1d4b3fe_17 e = .exercised ∨
      review check_c890c1d4b3fe_17 e = .prohibited ↔ occurred check_c890c1d4b3fe_17 e :=
  event_iff check_c890c1d4b3fe_17 e
example : tests check_c890c1d4b3fe_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文节选
第七条（节选）　具备停车条件的国家机关、社会团体、企业事业单位和个体工商户应当做好停车秩序维护工作。
正向行为及其限定核对
-/
def check_6ed75a1ca7b4_7 : Rule :=
  ⟨"具备停车条件的国家机关、社会团体、企业事业单位和个体工商户", .duty, none, "做好", "停车秩序维护工作"⟩
theorem rule_6ed75a1ca7b4_7 (e : Evidence) :
    review check_6ed75a1ca7b4_7 e = .fulfilled ∨ review check_6ed75a1ca7b4_7 e = .exercised ∨
      review check_6ed75a1ca7b4_7 e = .prohibited ↔ occurred check_6ed75a1ca7b4_7 e :=
  event_iff check_6ed75a1ca7b4_7 e
example : tests check_6ed75a1ca7b4_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第十九条（节选）　殡仪服务过程中因工作人员失职造成骨灰丢失或者错付，应当承担丧户的损失。
正向行为及其限定核对
-/
def check_7540a8dd8169_19 : Rule :=
  ⟨"殡仪服务过程中因工作人员失职造成骨灰丢失或者错付，", .duty, none, "承担", "丧户的损失"⟩
theorem rule_7540a8dd8169_19 (e : Evidence) :
    review check_7540a8dd8169_19 e = .fulfilled ∨ review check_7540a8dd8169_19 e = .exercised ∨
      review check_7540a8dd8169_19 e = .prohibited ↔ occurred check_7540a8dd8169_19 e :=
  event_iff check_7540a8dd8169_19 e
example : tests check_7540a8dd8169_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《抚顺市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d
原文节选
第九条（节选）　对农村居民皆伐自留山和个人承包集体的林木，应当采取有效的水土保持措施。
正向行为及其限定核对
-/
def check_6a6006ead327_9 : Rule :=
  ⟨"对农村居民皆伐自留山和个人承包集体的林木，", .duty, none, "采取", "有效的水土保持措施"⟩
theorem rule_6a6006ead327_9 (e : Evidence) :
    review check_6a6006ead327_9 e = .fulfilled ∨ review check_6a6006ead327_9 e = .exercised ∨
      review check_6a6006ead327_9 e = .prohibited ↔ occurred check_6a6006ead327_9 e :=
  event_iff check_6a6006ead327_9 e
example : tests check_6a6006ead327_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《抚顺市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d
原文节选
第二十一条（节选）　城市开发建设项目和矿山生产建设项目应当纳入水土保持重点监测、监督范围，
正向行为及其限定核对
-/
def check_6a6006ead327_21 : Rule :=
  ⟨"城市开发建设项目和矿山生产建设项目", .duty, none, "纳入", "水土保持重点监测、监督范围"⟩
theorem rule_6a6006ead327_21 (e : Evidence) :
    review check_6a6006ead327_21 e = .fulfilled ∨ review check_6a6006ead327_21 e = .exercised ∨
      review check_6a6006ead327_21 e = .prohibited ↔ occurred check_6a6006ead327_21 e :=
  event_iff check_6a6006ead327_21 e
example : tests check_6a6006ead327_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《抚顺市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282feaf67370
原文节选
第四条（节选）　一切有接受教育能力的公民都应当自觉接受法治宣传教育。
正向行为及其限定核对
-/
def check_f7b888c6c7c2_4 : Rule :=
  ⟨"一切有接受教育能力的公民都", .duty, (some "自觉"), "接受", "法治宣传教育"⟩
theorem rule_f7b888c6c7c2_4 (e : Evidence) :
    review check_f7b888c6c7c2_4 e = .fulfilled ∨ review check_f7b888c6c7c2_4 e = .exercised ∨
      review check_f7b888c6c7c2_4 e = .prohibited ↔ occurred check_f7b888c6c7c2_4 e :=
  event_iff check_f7b888c6c7c2_4 e
example : tests check_f7b888c6c7c2_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第二十五条（节选）　厨余垃圾由市、县（区）人民政府通过招投标方式依法确定收集、运输、无害化处理单位,收集、运输中应当使用密闭车辆直接运输至无害化处理厂（站）处置。
正向行为及其限定核对
-/
def check_5bd3e7a2b4f3_25 : Rule :=
  ⟨"厨余垃圾由市、县（区）人民政府通过招投标方式依法确定收集、运输、无害化处理单位,收集、运输中", .duty, none, "使用", "密闭车辆直接运输至无害化处理厂（站）处置"⟩
theorem rule_5bd3e7a2b4f3_25 (e : Evidence) :
    review check_5bd3e7a2b4f3_25 e = .fulfilled ∨ review check_5bd3e7a2b4f3_25 e = .exercised ∨
      review check_5bd3e7a2b4f3_25 e = .prohibited ↔ occurred check_5bd3e7a2b4f3_25 e :=
  event_iff check_5bd3e7a2b4f3_25 e
example : tests check_5bd3e7a2b4f3_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第七条（节选）　市、县（区）人民政府对敬老、养老、助老成绩显著的组织、家庭或者个人和对社会发展做出突出贡献的老年人，应当给予表彰或者奖励。
正向行为及其限定核对
-/
def check_1d737ae02982_7 : Rule :=
  ⟨"市、县（区）人民政府对敬老、养老、助老成绩显著的组织、家庭或者个人和对社会发展做出突出贡献的老年人，", .duty, none, "给予", "表彰或者奖励"⟩
theorem rule_1d737ae02982_7 (e : Evidence) :
    review check_1d737ae02982_7 e = .fulfilled ∨ review check_1d737ae02982_7 e = .exercised ∨
      review check_1d737ae02982_7 e = .prohibited ↔ occurred check_1d737ae02982_7 e :=
  event_iff check_1d737ae02982_7 e
example : tests check_1d737ae02982_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第三十六条（节选）　科技重点基础设施、重大科技工程等建设项目应当纳入城乡总体规划、年度土地利用计划和公共投资计划。
正向行为及其限定核对
-/
def check_a3d245287a44_36 : Rule :=
  ⟨"科技重点基础设施、重大科技工程等建设项目", .duty, none, "纳入", "城乡总体规划、年度土地利用计划和公共投资计划"⟩
theorem rule_a3d245287a44_36 (e : Evidence) :
    review check_a3d245287a44_36 e = .fulfilled ∨ review check_a3d245287a44_36 e = .exercised ∨
      review check_a3d245287a44_36 e = .prohibited ↔ occurred check_a3d245287a44_36 e :=
  event_iff check_a3d245287a44_36 e
example : tests check_a3d245287a44_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
