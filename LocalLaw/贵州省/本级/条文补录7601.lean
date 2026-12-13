import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第四十八条（节选）　教育教学工作应当贯彻国家教育方针，
正向行为及其限定核对
-/
def check_a3325c4dc336_48 : Rule :=
  ⟨"教育教学工作", .duty, none, "贯彻", "国家教育方针"⟩
theorem rule_a3325c4dc336_48 (e : Evidence) :
    review check_a3325c4dc336_48 e = .fulfilled ∨ review check_a3325c4dc336_48 e = .exercised ∨
      review check_a3325c4dc336_48 e = .prohibited ↔ occurred check_a3325c4dc336_48 e :=
  event_iff check_a3325c4dc336_48 e
example : tests check_a3325c4dc336_48 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文节选
第二十九条（节选）　乡、民族乡、镇人民代表大会代表出席本级人民代表大会会议和闭会期间参加由主席团安排的代表活动，代表所在单位应当给予时间保障，
正向行为及其限定核对
-/
def check_4e7888ee4e7a_29 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会代表出席本级人民代表大会会议和闭会期间参加由主席团安排的代表活动，代表所在单位", .duty, none, "给予", "时间保障"⟩
theorem rule_4e7888ee4e7a_29 (e : Evidence) :
    review check_4e7888ee4e7a_29 e = .fulfilled ∨ review check_4e7888ee4e7a_29 e = .exercised ∨
      review check_4e7888ee4e7a_29 e = .prohibited ↔ occurred check_4e7888ee4e7a_29 e :=
  event_iff check_4e7888ee4e7a_29 e
example : tests check_4e7888ee4e7a_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第三十二条（节选）　从事交通建设工程施工活动的施工单位，应当依法取得相应等级的资质证书和安全生产许可证，
正向行为及其限定核对
-/
def check_847767d81c15_32 : Rule :=
  ⟨"从事交通建设工程施工活动的施工单位，", .duty, (some "依法"), "取得", "相应等级的资质证书和安全生产许可证"⟩
theorem rule_847767d81c15_32 (e : Evidence) :
    review check_847767d81c15_32 e = .fulfilled ∨ review check_847767d81c15_32 e = .exercised ∨
      review check_847767d81c15_32 e = .prohibited ↔ occurred check_847767d81c15_32 e :=
  event_iff check_847767d81c15_32 e
example : tests check_847767d81c15_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第四十五条（节选）　施工单位在施工现场所使用的机具、设备（含特种设备）等应当符合有关规定要求，
正向行为及其限定核对
-/
def check_847767d81c15_45 : Rule :=
  ⟨"施工单位在施工现场所使用的机具、设备（含特种设备）等", .duty, none, "符合", "有关规定要求"⟩
theorem rule_847767d81c15_45 (e : Evidence) :
    review check_847767d81c15_45 e = .fulfilled ∨ review check_847767d81c15_45 e = .exercised ∨
      review check_847767d81c15_45 e = .prohibited ↔ occurred check_847767d81c15_45 e :=
  event_iff check_847767d81c15_45 e
example : tests check_847767d81c15_45 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省人工影响天气条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f
原文节选
第十条（节选）　利用高炮、火箭发射装置从事人工影响天气作业的人员，应当符合国家规定的条件，
正向行为及其限定核对
-/
def check_ee558237ce8d_10 : Rule :=
  ⟨"利用高炮、火箭发射装置从事人工影响天气作业的人员，", .duty, none, "符合", "国家规定的条件"⟩
theorem rule_ee558237ce8d_10 (e : Evidence) :
    review check_ee558237ce8d_10 e = .fulfilled ∨ review check_ee558237ce8d_10 e = .exercised ∨
      review check_ee558237ce8d_10 e = .prohibited ↔ occurred check_ee558237ce8d_10 e :=
  event_iff check_ee558237ce8d_10 e
example : tests check_ee558237ce8d_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第二十一条（节选）　工资集体协商应当采用协商会议的形式。
正向行为及其限定核对
-/
def check_4b1ba96c0783_21 : Rule :=
  ⟨"工资集体协商", .duty, none, "采用", "协商会议的形式"⟩
theorem rule_4b1ba96c0783_21 (e : Evidence) :
    review check_4b1ba96c0783_21 e = .fulfilled ∨ review check_4b1ba96c0783_21 e = .exercised ∨
      review check_4b1ba96c0783_21 e = .prohibited ↔ occurred check_4b1ba96c0783_21 e :=
  event_iff check_4b1ba96c0783_21 e
example : tests check_4b1ba96c0783_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第三十一条（节选）　区域、行业工资集体合同草案应当提交区域、行业职工代表大会或者职工大会审议通过。
正向行为及其限定核对
-/
def check_4b1ba96c0783_31 : Rule :=
  ⟨"区域、行业工资集体合同草案", .duty, none, "提交", "区域、行业职工代表大会或者职工大会审议通过"⟩
theorem rule_4b1ba96c0783_31 (e : Evidence) :
    review check_4b1ba96c0783_31 e = .fulfilled ∨ review check_4b1ba96c0783_31 e = .exercised ∨
      review check_4b1ba96c0783_31 e = .prohibited ↔ occurred check_4b1ba96c0783_31 e :=
  event_iff check_4b1ba96c0783_31 e
example : tests check_4b1ba96c0783_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第三十一条（节选）　高级管理人员不得作为职工董事、职工监事候选人。
禁止行为与对象同案核对
-/
def check_4217b32fbe9f_31 : Rule :=
  ⟨"高级管理人员", .ban, none, "作为", "职工董事、职工监事候选人"⟩
theorem rule_4217b32fbe9f_31 (e : Evidence) :
    review check_4217b32fbe9f_31 e = .fulfilled ∨ review check_4217b32fbe9f_31 e = .exercised ∨
      review check_4217b32fbe9f_31 e = .prohibited ↔ occurred check_4217b32fbe9f_31 e :=
  event_iff check_4217b32fbe9f_31 e
example : tests check_4217b32fbe9f_31 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文节选
第十六条（节选）　经双方代表协商一致的集体合同草案应当提交职工代表大会或者职工大会讨论、表决，
正向行为及其限定核对
-/
def check_6b718a41a3f5_16 : Rule :=
  ⟨"经双方代表协商一致的集体合同草案", .duty, none, "提交", "职工代表大会或者职工大会讨论、表决"⟩
theorem rule_6b718a41a3f5_16 (e : Evidence) :
    review check_6b718a41a3f5_16 e = .fulfilled ∨ review check_6b718a41a3f5_16 e = .exercised ∨
      review check_6b718a41a3f5_16 e = .prohibited ↔ occurred check_6b718a41a3f5_16 e :=
  event_iff check_6b718a41a3f5_16 e
example : tests check_6b718a41a3f5_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第四十五条（节选）　从事民族文化产品生产、经营、服务等活动的单位和个人，应当自觉维护民族文化品牌形象，
正向行为及其限定核对
-/
def check_e4d9db9a20ae_45 : Rule :=
  ⟨"从事民族文化产品生产、经营、服务等活动的单位和个人，", .duty, (some "自觉"), "维护", "民族文化品牌形象"⟩
theorem rule_e4d9db9a20ae_45 (e : Evidence) :
    review check_e4d9db9a20ae_45 e = .fulfilled ∨ review check_e4d9db9a20ae_45 e = .exercised ∨
      review check_e4d9db9a20ae_45 e = .prohibited ↔ occurred check_e4d9db9a20ae_45 e :=
  event_iff check_e4d9db9a20ae_45 e
example : tests check_e4d9db9a20ae_45 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第十一条（节选）　编制传统村落保护和发展规划，应当符合传统村落实际，
正向行为及其限定核对
-/
def check_bc7c48a1e45f_11 : Rule :=
  ⟨"编制传统村落保护和发展规划，", .duty, none, "符合", "传统村落实际"⟩
theorem rule_bc7c48a1e45f_11 (e : Evidence) :
    review check_bc7c48a1e45f_11 e = .fulfilled ∨ review check_bc7c48a1e45f_11 e = .exercised ∨
      review check_bc7c48a1e45f_11 e = .prohibited ↔ occurred check_bc7c48a1e45f_11 e :=
  event_iff check_bc7c48a1e45f_11 e
example : tests check_bc7c48a1e45f_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第三十二条（节选）　使用与传统村落相关的非物质文化遗产，应当尊重其形式和内涵，
正向行为及其限定核对
-/
def check_bc7c48a1e45f_32 : Rule :=
  ⟨"使用与传统村落相关的非物质文化遗产，", .duty, none, "尊重", "其形式和内涵"⟩
theorem rule_bc7c48a1e45f_32 (e : Evidence) :
    review check_bc7c48a1e45f_32 e = .fulfilled ∨ review check_bc7c48a1e45f_32 e = .exercised ∨
      review check_bc7c48a1e45f_32 e = .prohibited ↔ occurred check_bc7c48a1e45f_32 e :=
  event_iff check_bc7c48a1e45f_32 e
example : tests check_bc7c48a1e45f_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第七条（节选）　工会、共青团、妇联等社会团体和企业事业单位、村（居）民委员会应当做好本单位、本系统、本辖区内的民族团结进步工作。
正向行为及其限定核对
-/
def check_35fdb7b54d77_7 : Rule :=
  ⟨"工会、共青团、妇联等社会团体和企业事业单位、村（居）民委员会", .duty, none, "做好", "本单位、本系统、本辖区内的民族团结进步工作"⟩
theorem rule_35fdb7b54d77_7 (e : Evidence) :
    review check_35fdb7b54d77_7 e = .fulfilled ∨ review check_35fdb7b54d77_7 e = .exercised ∨
      review check_35fdb7b54d77_7 e = .prohibited ↔ occurred check_35fdb7b54d77_7 e :=
  event_iff check_35fdb7b54d77_7 e
example : tests check_35fdb7b54d77_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第四十四条（节选）　单位转化职务科技成果时，科技成果完成人不得阻碍转化，
禁止行为与对象同案核对
-/
def check_cbe903034ad2_44 : Rule :=
  ⟨"单位转化职务科技成果时，科技成果完成人", .ban, none, "阻碍", "转化"⟩
theorem rule_cbe903034ad2_44 (e : Evidence) :
    review check_cbe903034ad2_44 e = .fulfilled ∨ review check_cbe903034ad2_44 e = .exercised ∨
      review check_cbe903034ad2_44 e = .prohibited ↔ occurred check_cbe903034ad2_44 e :=
  event_iff check_cbe903034ad2_44 e
example : tests check_cbe903034ad2_44 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文节选
第十五条（节选）　保健用品生产者、销售者应当保证保健用品安全，
正向行为及其限定核对
-/
def check_a61d605622df_15 : Rule :=
  ⟨"保健用品生产者、销售者", .duty, none, "保证", "保健用品安全"⟩
theorem rule_a61d605622df_15 (e : Evidence) :
    review check_a61d605622df_15 e = .fulfilled ∨ review check_a61d605622df_15 e = .exercised ∨
      review check_a61d605622df_15 e = .prohibited ↔ occurred check_a61d605622df_15 e :=
  event_iff check_a61d605622df_15 e
example : tests check_a61d605622df_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第二十四条（节选）　信息化工程建设应当使用经信息化行政主管部门登记的软件，
正向行为及其限定核对
-/
def check_ad01ba2e01b0_24 : Rule :=
  ⟨"信息化工程建设", .duty, none, "使用", "经信息化行政主管部门登记的软件"⟩
theorem rule_ad01ba2e01b0_24 (e : Evidence) :
    review check_ad01ba2e01b0_24 e = .fulfilled ∨ review check_ad01ba2e01b0_24 e = .exercised ∨
      review check_ad01ba2e01b0_24 e = .prohibited ↔ occurred check_ad01ba2e01b0_24 e :=
  event_iff check_ad01ba2e01b0_24 e
example : tests check_ad01ba2e01b0_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第十五条（节选）　县（市、区）公共图书馆应当实行总分馆制，
正向行为及其限定核对
-/
def check_3b1abaed1961_15 : Rule :=
  ⟨"县（市、区）公共图书馆", .duty, none, "实行", "总分馆制"⟩
theorem rule_3b1abaed1961_15 (e : Evidence) :
    review check_3b1abaed1961_15 e = .fulfilled ∨ review check_3b1abaed1961_15 e = .exercised ∨
      review check_3b1abaed1961_15 e = .prohibited ↔ occurred check_3b1abaed1961_15 e :=
  event_iff check_3b1abaed1961_15 e
example : tests check_3b1abaed1961_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第四十四条（节选）　公共图书馆应当改善服务条件、提高服务水平，
正向行为及其限定核对
-/
def check_3b1abaed1961_44 : Rule :=
  ⟨"公共图书馆", .duty, none, "改善", "服务条件、提高服务水平"⟩
theorem rule_3b1abaed1961_44 (e : Evidence) :
    review check_3b1abaed1961_44 e = .fulfilled ∨ review check_3b1abaed1961_44 e = .exercised ∨
      review check_3b1abaed1961_44 e = .prohibited ↔ occurred check_3b1abaed1961_44 e :=
  event_iff check_3b1abaed1961_44 e
example : tests check_3b1abaed1961_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第三十四条（节选）　辅警应当严格执行请示报告制度，
正向行为及其限定核对
-/
def check_0eed7c43ff5b_34 : Rule :=
  ⟨"辅警", .duty, (some "严格"), "执行", "请示报告制度"⟩
theorem rule_0eed7c43ff5b_34 (e : Evidence) :
    review check_0eed7c43ff5b_34 e = .fulfilled ∨ review check_0eed7c43ff5b_34 e = .exercised ∨
      review check_0eed7c43ff5b_34 e = .prohibited ↔ occurred check_0eed7c43ff5b_34 e :=
  event_iff check_0eed7c43ff5b_34 e
example : tests check_0eed7c43ff5b_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第二十条（节选）　公证人员不得作为当事人的代理人向本公证机构申请公证。
禁止行为与对象同案核对
-/
def check_a9b8c7ab3dbf_20 : Rule :=
  ⟨"公证人员", .ban, none, "作为", "当事人的代理人向本公证机构申请公证"⟩
theorem rule_a9b8c7ab3dbf_20 (e : Evidence) :
    review check_a9b8c7ab3dbf_20 e = .fulfilled ∨ review check_a9b8c7ab3dbf_20 e = .exercised ∨
      review check_a9b8c7ab3dbf_20 e = .prohibited ↔ occurred check_a9b8c7ab3dbf_20 e :=
  event_iff check_a9b8c7ab3dbf_20 e
example : tests check_a9b8c7ab3dbf_20 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第二十四条（节选）　农业机械驾驶、操作人员应当服从农业机械化主管部门的安排，
正向行为及其限定核对
-/
def check_ab3ae86e2ad9_24 : Rule :=
  ⟨"农业机械驾驶、操作人员", .duty, none, "服从", "农业机械化主管部门的安排"⟩
theorem rule_ab3ae86e2ad9_24 (e : Evidence) :
    review check_ab3ae86e2ad9_24 e = .fulfilled ∨ review check_ab3ae86e2ad9_24 e = .exercised ∨
      review check_ab3ae86e2ad9_24 e = .prohibited ↔ occurred check_ab3ae86e2ad9_24 e :=
  event_iff check_ab3ae86e2ad9_24 e
example : tests check_ab3ae86e2ad9_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第二十六条（节选）　销售的种子应当符合国家或者行业标准，
正向行为及其限定核对
-/
def check_b2202d0dd9e2_26 : Rule :=
  ⟨"销售的种子", .duty, none, "符合", "国家或者行业标准"⟩
theorem rule_b2202d0dd9e2_26 (e : Evidence) :
    review check_b2202d0dd9e2_26 e = .fulfilled ∨ review check_b2202d0dd9e2_26 e = .exercised ∨
      review check_b2202d0dd9e2_26 e = .prohibited ↔ occurred check_b2202d0dd9e2_26 e :=
  event_iff check_b2202d0dd9e2_26 e
example : tests check_b2202d0dd9e2_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b
原文节选
第十六条（节选）　经营者不得滥用平台规则，
禁止行为与对象同案核对
-/
def check_023d3308a771_16 : Rule :=
  ⟨"经营者", .ban, none, "滥用", "平台规则"⟩
theorem rule_023d3308a771_16 (e : Evidence) :
    review check_023d3308a771_16 e = .fulfilled ∨ review check_023d3308a771_16 e = .exercised ∨
      review check_023d3308a771_16 e = .prohibited ↔ occurred check_023d3308a771_16 e :=
  event_iff check_023d3308a771_16 e
example : tests check_023d3308a771_16 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第十二条（节选）　产生工业固体废物的单位，应当取得排污许可证。
正向行为及其限定核对
-/
def check_8be41f09ca4b_12 : Rule :=
  ⟨"产生工业固体废物的单位，", .duty, none, "取得", "排污许可证"⟩
theorem rule_8be41f09ca4b_12 (e : Evidence) :
    review check_8be41f09ca4b_12 e = .fulfilled ∨ review check_8be41f09ca4b_12 e = .exercised ∨
      review check_8be41f09ca4b_12 e = .prohibited ↔ occurred check_8be41f09ca4b_12 e :=
  event_iff check_8be41f09ca4b_12 e
example : tests check_8be41f09ca4b_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第三十二条（节选）　在生态保护红线区域、永久基本农田集中区域、河湖管理范围和其他需要特别保护的区域内，禁止建设生活垃圾填埋场。
禁止行为与对象同案核对
-/
def check_8be41f09ca4b_32 : Rule :=
  ⟨"在生态保护红线区域、永久基本农田集中区域、河湖管理范围和其他需要特别保护的区域内，", .ban, none, "建设", "生活垃圾填埋场"⟩
theorem rule_8be41f09ca4b_32 (e : Evidence) :
    review check_8be41f09ca4b_32 e = .fulfilled ∨ review check_8be41f09ca4b_32 e = .exercised ∨
      review check_8be41f09ca4b_32 e = .prohibited ↔ occurred check_8be41f09ca4b_32 e :=
  event_iff check_8be41f09ca4b_32 e
example : tests check_8be41f09ca4b_32 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第二十三条（节选）　县、乡镇人民政府、街道办事处应当组织农村集体经济组织或者村民委员会开展田、水、路、林、村综合整治，
正向行为及其限定核对
-/
def check_8fb18be3bb51_23 : Rule :=
  ⟨"县、乡镇人民政府、街道办事处", .duty, none, "组织", "农村集体经济组织或者村民委员会开展田、水、路、林、村综合整治"⟩
theorem rule_8fb18be3bb51_23 (e : Evidence) :
    review check_8fb18be3bb51_23 e = .fulfilled ∨ review check_8fb18be3bb51_23 e = .exercised ∨
      review check_8fb18be3bb51_23 e = .prohibited ↔ occurred check_8fb18be3bb51_23 e :=
  event_iff check_8fb18be3bb51_23 e
example : tests check_8fb18be3bb51_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第四十八条（节选）　农村村民建住宅，应当符合国土空间规划，
正向行为及其限定核对
-/
def check_8fb18be3bb51_48 : Rule :=
  ⟨"农村村民建住宅，", .duty, none, "符合", "国土空间规划"⟩
theorem rule_8fb18be3bb51_48 (e : Evidence) :
    review check_8fb18be3bb51_48 e = .fulfilled ∨ review check_8fb18be3bb51_48 e = .exercised ∨
      review check_8fb18be3bb51_48 e = .prohibited ↔ occurred check_8fb18be3bb51_48 e :=
  event_iff check_8fb18be3bb51_48 e
example : tests check_8fb18be3bb51_48 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第五十四条（节选）　禁止违背农村村民意愿强制流转宅基地，
禁止行为与对象同案核对
-/
def check_8fb18be3bb51_54 : Rule :=
  ⟨"", .ban, none, "违背", "农村村民意愿强制流转宅基地"⟩
theorem rule_8fb18be3bb51_54 (e : Evidence) :
    review check_8fb18be3bb51_54 e = .fulfilled ∨ review check_8fb18be3bb51_54 e = .exercised ∨
      review check_8fb18be3bb51_54 e = .prohibited ↔ occurred check_8fb18be3bb51_54 e :=
  event_iff check_8fb18be3bb51_54 e
example : tests check_8fb18be3bb51_54 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《贵州省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eff7b7191d47
原文节选
第九条（节选）　承担列入规划的地方志编纂任务的有关单位、组织，应当保障工作条件，
正向行为及其限定核对
-/
def check_351b49f9a7e9_9 : Rule :=
  ⟨"承担列入规划的地方志编纂任务的有关单位、组织，", .duty, none, "保障", "工作条件"⟩
theorem rule_351b49f9a7e9_9 (e : Evidence) :
    review check_351b49f9a7e9_9 e = .fulfilled ∨ review check_351b49f9a7e9_9 e = .exercised ∨
      review check_351b49f9a7e9_9 e = .prohibited ↔ occurred check_351b49f9a7e9_9 e :=
  event_iff check_351b49f9a7e9_9 e
example : tests check_351b49f9a7e9_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eff7b7191d47
原文节选
第十一条（节选）　志书、年鉴编纂人员实行专兼职相结合，专职编纂人员应当具备相应的专业知识。
正向行为及其限定核对
-/
def check_351b49f9a7e9_11 : Rule :=
  ⟨"志书、年鉴编纂人员实行专兼职相结合，专职编纂人员", .duty, none, "具备", "相应的专业知识"⟩
theorem rule_351b49f9a7e9_11 (e : Evidence) :
    review check_351b49f9a7e9_11 e = .fulfilled ∨ review check_351b49f9a7e9_11 e = .exercised ∨
      review check_351b49f9a7e9_11 e = .prohibited ↔ occurred check_351b49f9a7e9_11 e :=
  event_iff check_351b49f9a7e9_11 e
example : tests check_351b49f9a7e9_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第五十六条（节选）　法规草案与其他法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_3f94a88eb82f_56 : Rule :=
  ⟨"法规草案与其他法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_3f94a88eb82f_56 (e : Evidence) :
    review check_3f94a88eb82f_56 e = .fulfilled ∨ review check_3f94a88eb82f_56 e = .exercised ∨
      review check_3f94a88eb82f_56 e = .prohibited ↔ occurred check_3f94a88eb82f_56 e :=
  event_iff check_3f94a88eb82f_56 e
example : tests check_3f94a88eb82f_56 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第十三条（节选）　利用候车亭、站牌和运营车辆设置的广告，不得影响城市公共交通设施和车辆运营安全，
禁止行为与对象同案核对
-/
def check_92abd2f60118_13 : Rule :=
  ⟨"利用候车亭、站牌和运营车辆设置的广告，", .ban, none, "影响", "城市公共交通设施和车辆运营安全"⟩
theorem rule_92abd2f60118_13 (e : Evidence) :
    review check_92abd2f60118_13 e = .fulfilled ∨ review check_92abd2f60118_13 e = .exercised ∨
      review check_92abd2f60118_13 e = .prohibited ↔ occurred check_92abd2f60118_13 e :=
  event_iff check_92abd2f60118_13 e
example : tests check_92abd2f60118_13 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第十六条（节选）　不同线路的同一站点应当使用同一站名。
正向行为及其限定核对
-/
def check_92abd2f60118_16 : Rule :=
  ⟨"不同线路的同一站点", .duty, none, "使用", "同一站名"⟩
theorem rule_92abd2f60118_16 (e : Evidence) :
    review check_92abd2f60118_16 e = .fulfilled ∨ review check_92abd2f60118_16 e = .exercised ∨
      review check_92abd2f60118_16 e = .prohibited ↔ occurred check_92abd2f60118_16 e :=
  event_iff check_92abd2f60118_16 e
example : tests check_92abd2f60118_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第四条（节选）　居民委员会的换届选举工作由省统一部署，省、市（州）、县（市、区）、街道应当分别建立换届选举领导和工作机制，
正向行为及其限定核对
-/
def check_4b702b7d787b_4 : Rule :=
  ⟨"居民委员会的换届选举工作由省统一部署，省、市（州）、县（市、区）、街道", .duty, (some "分别"), "建立", "换届选举领导和工作机制"⟩
theorem rule_4b702b7d787b_4 (e : Evidence) :
    review check_4b702b7d787b_4 e = .fulfilled ∨ review check_4b702b7d787b_4 e = .exercised ∨
      review check_4b702b7d787b_4 e = .prohibited ↔ occurred check_4b702b7d787b_4 e :=
  event_iff check_4b702b7d787b_4 e
example : tests check_4b702b7d787b_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文节选
第七条（节选）　县级和乡、镇土地利用总体规划应当确定基本农田保护区，
正向行为及其限定核对
-/
def check_a5f4787c5811_7 : Rule :=
  ⟨"县级和乡、镇土地利用总体规划", .duty, none, "确定", "基本农田保护区"⟩
theorem rule_a5f4787c5811_7 (e : Evidence) :
    review check_a5f4787c5811_7 e = .fulfilled ∨ review check_a5f4787c5811_7 e = .exercised ∨
      review check_a5f4787c5811_7 e = .prohibited ↔ occurred check_a5f4787c5811_7 e :=
  event_iff check_a5f4787c5811_7 e
example : tests check_a5f4787c5811_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文节选
第十五条（节选）　使用基本农田进行农业生产的单位和个人，必须保护农田水利设施，
正向行为及其限定核对
-/
def check_a5f4787c5811_15 : Rule :=
  ⟨"使用基本农田进行农业生产的单位和个人，", .duty, none, "保护", "农田水利设施"⟩
theorem rule_a5f4787c5811_15 (e : Evidence) :
    review check_a5f4787c5811_15 e = .fulfilled ∨ review check_a5f4787c5811_15 e = .exercised ∨
      review check_a5f4787c5811_15 e = .prohibited ↔ occurred check_a5f4787c5811_15 e :=
  event_iff check_a5f4787c5811_15 e
example : tests check_a5f4787c5811_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省夜郎湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aeda6ff15b5
原文节选
第十四条（节选）　禁止破坏夜郎湖水资源环境保护范围内的地形和植被，
禁止行为与对象同案核对
-/
def check_af61c35e1ea6_14 : Rule :=
  ⟨"", .ban, none, "破坏", "夜郎湖水资源环境保护范围内的地形和植被"⟩
theorem rule_af61c35e1ea6_14 (e : Evidence) :
    review check_af61c35e1ea6_14 e = .fulfilled ∨ review check_af61c35e1ea6_14 e = .exercised ∨
      review check_af61c35e1ea6_14 e = .prohibited ↔ occurred check_af61c35e1ea6_14 e :=
  event_iff check_af61c35e1ea6_14 e
example : tests check_af61c35e1ea6_14 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第七十二条（节选）　建立独立、公正、科学、透明的扶贫成效第三方评估机制，可以委托有关科研机构和社会组织，
可选行为及其限定核对
-/
def check_fbfe4831ebdb_72 : Rule :=
  ⟨"建立独立、公正、科学、透明的扶贫成效第三方评估机制，", .option, none, "委托", "有关科研机构和社会组织"⟩
theorem rule_fbfe4831ebdb_72 (e : Evidence) :
    review check_fbfe4831ebdb_72 e = .fulfilled ∨ review check_fbfe4831ebdb_72 e = .exercised ∨
      review check_fbfe4831ebdb_72 e = .prohibited ↔ occurred check_fbfe4831ebdb_72 e :=
  event_iff check_fbfe4831ebdb_72 e
example : tests check_fbfe4831ebdb_72 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第七十八条（节选）　在扶贫对象精准识别和脱贫认定工作中，任何单位和个人不得采取弄虚作假或者胁迫等不正当手段，
禁止行为与对象同案核对
-/
def check_fbfe4831ebdb_78 : Rule :=
  ⟨"在扶贫对象精准识别和脱贫认定工作中，任何单位和个人", .ban, none, "采取", "弄虚作假或者胁迫等不正当手段"⟩
theorem rule_fbfe4831ebdb_78 (e : Evidence) :
    review check_fbfe4831ebdb_78 e = .fulfilled ∨ review check_fbfe4831ebdb_78 e = .exercised ∨
      review check_fbfe4831ebdb_78 e = .prohibited ↔ occurred check_fbfe4831ebdb_78 e :=
  event_iff check_fbfe4831ebdb_78 e
example : tests check_fbfe4831ebdb_78 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第二十条（节选）　处理数据应当保护原始数据，
正向行为及其限定核对
-/
def check_a29264758ec6_20 : Rule :=
  ⟨"处理数据", .duty, none, "保护", "原始数据"⟩
theorem rule_a29264758ec6_20 (e : Evidence) :
    review check_a29264758ec6_20 e = .fulfilled ∨ review check_a29264758ec6_20 e = .exercised ∨
      review check_a29264758ec6_20 e = .prohibited ↔ occurred check_a29264758ec6_20 e :=
  event_iff check_a29264758ec6_20 e
example : tests check_a29264758ec6_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第二十一条（节选）　交换数据应当维护数据的完整性、可用性。
正向行为及其限定核对
-/
def check_a29264758ec6_21 : Rule :=
  ⟨"交换数据", .duty, none, "维护", "数据的完整性、可用性"⟩
theorem rule_a29264758ec6_21 (e : Evidence) :
    review check_a29264758ec6_21 e = .fulfilled ∨ review check_a29264758ec6_21 e = .exercised ∨
      review check_a29264758ec6_21 e = .prohibited ↔ occurred check_a29264758ec6_21 e :=
  event_iff check_a29264758ec6_21 e
example : tests check_a29264758ec6_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第四十条（节选）　城市建成区和县城饮食服务业应当使用天然气、液化石油气、电或者其他清洁能源。
正向行为及其限定核对
-/
def check_af8aece8f9ad_40 : Rule :=
  ⟨"城市建成区和县城饮食服务业", .duty, none, "使用", "天然气、液化石油气、电或者其他清洁能源"⟩
theorem rule_af8aece8f9ad_40 (e : Evidence) :
    review check_af8aece8f9ad_40 e = .fulfilled ∨ review check_af8aece8f9ad_40 e = .exercised ∨
      review check_af8aece8f9ad_40 e = .prohibited ↔ occurred check_af8aece8f9ad_40 e :=
  event_iff check_af8aece8f9ad_40 e
example : tests check_af8aece8f9ad_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c784a246f5
原文节选
第十七条（节选）　经营技防产品的单位和个人，应当实行进货检查验证制度，
正向行为及其限定核对
-/
def check_5f40d56fd4fe_17 : Rule :=
  ⟨"经营技防产品的单位和个人，", .duty, none, "实行", "进货检查验证制度"⟩
theorem rule_5f40d56fd4fe_17 (e : Evidence) :
    review check_5f40d56fd4fe_17 e = .fulfilled ∨ review check_5f40d56fd4fe_17 e = .exercised ∨
      review check_5f40d56fd4fe_17 e = .prohibited ↔ occurred check_5f40d56fd4fe_17 e :=
  event_iff check_5f40d56fd4fe_17 e
example : tests check_5f40d56fd4fe_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第二十二条（节选）　安顺屯堡所在地县、市级人民政府文化行政部门对列入本级非物质文化遗产代表性项目名录的安顺屯堡非物质文化遗产项目，可以认定代表性传承人。
可选行为及其限定核对
-/
def check_f0a9db752601_22 : Rule :=
  ⟨"安顺屯堡所在地县、市级人民政府文化行政部门对列入本级非物质文化遗产代表性项目名录的安顺屯堡非物质文化遗产项目，", .option, none, "认定", "代表性传承人"⟩
theorem rule_f0a9db752601_22 (e : Evidence) :
    review check_f0a9db752601_22 e = .fulfilled ∨ review check_f0a9db752601_22 e = .exercised ∨
      review check_f0a9db752601_22 e = .prohibited ↔ occurred check_f0a9db752601_22 e :=
  event_iff check_f0a9db752601_22 e
example : tests check_f0a9db752601_22 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第三十一条（节选）　利用安顺屯堡文化遗产资源，应当尊重其真实性和文化内涵，
正向行为及其限定核对
-/
def check_f0a9db752601_31 : Rule :=
  ⟨"利用安顺屯堡文化遗产资源，", .duty, none, "尊重", "其真实性和文化内涵"⟩
theorem rule_f0a9db752601_31 (e : Evidence) :
    review check_f0a9db752601_31 e = .fulfilled ∨ review check_f0a9db752601_31 e = .exercised ∨
      review check_f0a9db752601_31 e = .prohibited ↔ occurred check_f0a9db752601_31 e :=
  event_iff check_f0a9db752601_31 e
example : tests check_f0a9db752601_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第二十三条（节选）　任何组织和个人应当尊重宗教教职人员和信教公民的宗教信仰和宗教习惯，
正向行为及其限定核对
-/
def check_5ca8e990f689_23 : Rule :=
  ⟨"任何组织和个人", .duty, none, "尊重", "宗教教职人员和信教公民的宗教信仰和宗教习惯"⟩
theorem rule_5ca8e990f689_23 (e : Evidence) :
    review check_5ca8e990f689_23 e = .fulfilled ∨ review check_5ca8e990f689_23 e = .exercised ∨
      review check_5ca8e990f689_23 e = .prohibited ↔ occurred check_5ca8e990f689_23 e :=
  event_iff check_5ca8e990f689_23 e
example : tests check_5ca8e990f689_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第三十七条（节选）　非宗教团体、非宗教院校、非宗教活动场所、非指定的临时活动地点不得设置宗教设施、接受宗教性的捐赠，
禁止行为与对象同案核对
-/
def check_5ca8e990f689_37 : Rule :=
  ⟨"非宗教团体、非宗教院校、非宗教活动场所、非指定的临时活动地点", .ban, none, "设置", "宗教设施、接受宗教性的捐赠"⟩
theorem rule_5ca8e990f689_37 (e : Evidence) :
    review check_5ca8e990f689_37 e = .fulfilled ∨ review check_5ca8e990f689_37 e = .exercised ∨
      review check_5ca8e990f689_37 e = .prohibited ↔ occurred check_5ca8e990f689_37 e :=
  event_iff check_5ca8e990f689_37 e
example : tests check_5ca8e990f689_37 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第十一条（节选）　地方各级人民代表大会代表应当参加本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团统一安排的会前各项准备工作，
正向行为及其限定核对
-/
def check_e614d2d8eabb_11 : Rule :=
  ⟨"地方各级人民代表大会代表", .duty, none, "参加", "本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团统一安排的会前各项准备工作"⟩
theorem rule_e614d2d8eabb_11 (e : Evidence) :
    review check_e614d2d8eabb_11 e = .fulfilled ∨ review check_e614d2d8eabb_11 e = .exercised ∨
      review check_e614d2d8eabb_11 e = .prohibited ↔ occurred check_e614d2d8eabb_11 e :=
  event_iff check_e614d2d8eabb_11 e
example : tests check_e614d2d8eabb_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文节选
第七条（节选）　省水资源规划应当服从国家确定的重要江河、湖泊的流域规划；
正向行为及其限定核对
-/
def check_76fa98a93921_7 : Rule :=
  ⟨"省水资源规划", .duty, none, "服从", "国家确定的重要江河、湖泊的流域规划"⟩
theorem rule_76fa98a93921_7 (e : Evidence) :
    review check_76fa98a93921_7 e = .fulfilled ∨ review check_76fa98a93921_7 e = .exercised ∨
      review check_76fa98a93921_7 e = .prohibited ↔ occurred check_76fa98a93921_7 e :=
  event_iff check_76fa98a93921_7 e
example : tests check_76fa98a93921_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第八条（节选）　其共同的上级人民政府或者上级人民政府所属的市政公用事业主管部门应当加强指导监督。
正向行为及其限定核对
-/
def check_68dfe638cb55_8 : Rule :=
  ⟨"其共同的上级人民政府或者上级人民政府所属的市政公用事业主管部门", .duty, none, "加强", "指导监督"⟩
theorem rule_68dfe638cb55_8 (e : Evidence) :
    review check_68dfe638cb55_8 e = .fulfilled ∨ review check_68dfe638cb55_8 e = .exercised ∨
      review check_68dfe638cb55_8 e = .prohibited ↔ occurred check_68dfe638cb55_8 e :=
  event_iff check_68dfe638cb55_8 e
example : tests check_68dfe638cb55_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第五十六条（节选）　使用国有资金投资的建设工程发承包，必须采用工程量清单计价。
正向行为及其限定核对
-/
def check_314e16b7b217_56 : Rule :=
  ⟨"使用国有资金投资的建设工程发承包，", .duty, none, "采用", "工程量清单计价"⟩
theorem rule_314e16b7b217_56 (e : Evidence) :
    review check_314e16b7b217_56 e = .fulfilled ∨ review check_314e16b7b217_56 e = .exercised ∨
      review check_314e16b7b217_56 e = .prohibited ↔ occurred check_314e16b7b217_56 e :=
  event_iff check_314e16b7b217_56 e
example : tests check_314e16b7b217_56 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第五十七条（节选）　使用国有资金投资的建设工程发承包，必须采用工程量清单计价。
正向行为及其限定核对
-/
def check_314e16b7b217_57 : Rule :=
  ⟨"使用国有资金投资的建设工程发承包，", .duty, none, "采用", "工程量清单计价"⟩
theorem rule_314e16b7b217_57 (e : Evidence) :
    review check_314e16b7b217_57 e = .fulfilled ∨ review check_314e16b7b217_57 e = .exercised ∨
      review check_314e16b7b217_57 e = .prohibited ↔ occurred check_314e16b7b217_57 e :=
  event_iff check_314e16b7b217_57 e
example : tests check_314e16b7b217_57 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第四条（节选）　招标投标交易场所应当具备交易评标（评审）、交易验证以及有关现场业务的办理条件，
正向行为及其限定核对
-/
def check_f3c80488bb5b_4 : Rule :=
  ⟨"招标投标交易场所", .duty, none, "具备", "交易评标（评审）、交易验证以及有关现场业务的办理条件"⟩
theorem rule_f3c80488bb5b_4 (e : Evidence) :
    review check_f3c80488bb5b_4 e = .fulfilled ∨ review check_f3c80488bb5b_4 e = .exercised ∨
      review check_f3c80488bb5b_4 e = .prohibited ↔ occurred check_f3c80488bb5b_4 e :=
  event_iff check_f3c80488bb5b_4 e
example : tests check_f3c80488bb5b_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第三十四条（节选）　政府数据共享平台、开放平台应当具备数据调度溯源功能，
正向行为及其限定核对
-/
def check_edf5d9e01731_34 : Rule :=
  ⟨"政府数据共享平台、开放平台", .duty, none, "具备", "数据调度溯源功能"⟩
theorem rule_edf5d9e01731_34 (e : Evidence) :
    review check_edf5d9e01731_34 e = .fulfilled ∨ review check_edf5d9e01731_34 e = .exercised ∨
      review check_edf5d9e01731_34 e = .prohibited ↔ occurred check_edf5d9e01731_34 e :=
  event_iff check_edf5d9e01731_34 e
example : tests check_edf5d9e01731_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
原文节选
第十一条（节选）　教师应当维护学校正常的教学秩序，
正向行为及其限定核对
-/
def check_94309a0da2f0_11 : Rule :=
  ⟨"教师", .duty, none, "维护", "学校正常的教学秩序"⟩
theorem rule_94309a0da2f0_11 (e : Evidence) :
    review check_94309a0da2f0_11 e = .fulfilled ∨ review check_94309a0da2f0_11 e = .exercised ∨
      review check_94309a0da2f0_11 e = .prohibited ↔ occurred check_94309a0da2f0_11 e :=
  event_iff check_94309a0da2f0_11 e
example : tests check_94309a0da2f0_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第三十九条（节选）　学校应当加强文明校园建设，
正向行为及其限定核对
-/
def check_0b7bbd2bd614_39 : Rule :=
  ⟨"学校", .duty, none, "加强", "文明校园建设"⟩
theorem rule_0b7bbd2bd614_39 (e : Evidence) :
    review check_0b7bbd2bd614_39 e = .fulfilled ∨ review check_0b7bbd2bd614_39 e = .exercised ∨
      review check_0b7bbd2bd614_39 e = .prohibited ↔ occurred check_0b7bbd2bd614_39 e :=
  event_iff check_0b7bbd2bd614_39 e
example : tests check_0b7bbd2bd614_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第七条（节选）　任何单位或者个人不得擅自使用无线电频率，
禁止行为明示修饰语核对
-/
def check_930d5c4b7697_7 : Rule :=
  ⟨"任何单位或者个人", .ban, (some "擅自"), "使用", "无线电频率"⟩
theorem rule_930d5c4b7697_7 (e : Evidence) :
    review check_930d5c4b7697_7 e = .fulfilled ∨ review check_930d5c4b7697_7 e = .exercised ∨
      review check_930d5c4b7697_7 e = .prohibited ↔ occurred check_930d5c4b7697_7 e :=
  event_iff check_930d5c4b7697_7 e
example : tests check_930d5c4b7697_7 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第二十六条（节选）　电磁波宁静区所在地县级人民政府确定的管理部门、乡镇人民政府应当加强对电磁波宁静区的巡查工作，
正向行为及其限定核对
-/
def check_930d5c4b7697_26 : Rule :=
  ⟨"电磁波宁静区所在地县级人民政府确定的管理部门、乡镇人民政府", .duty, none, "加强", "对电磁波宁静区的巡查工作"⟩
theorem rule_930d5c4b7697_26 (e : Evidence) :
    review check_930d5c4b7697_26 e = .fulfilled ∨ review check_930d5c4b7697_26 e = .exercised ∨
      review check_930d5c4b7697_26 e = .prohibited ↔ occurred check_930d5c4b7697_26 e :=
  event_iff check_930d5c4b7697_26 e
example : tests check_930d5c4b7697_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第十条（节选）　共同生活的其他成年家庭成员应当协助未成年人的父母或者其他监护人抚养、教育和保护未成年人。
正向行为及其限定核对
-/
def check_89d8fa268aac_10 : Rule :=
  ⟨"共同生活的其他成年家庭成员", .duty, none, "协助", "未成年人的父母或者其他监护人抚养、教育和保护未成年人"⟩
theorem rule_89d8fa268aac_10 (e : Evidence) :
    review check_89d8fa268aac_10 e = .fulfilled ∨ review check_89d8fa268aac_10 e = .exercised ∨
      review check_89d8fa268aac_10 e = .prohibited ↔ occurred check_89d8fa268aac_10 e :=
  event_iff check_89d8fa268aac_10 e
example : tests check_89d8fa268aac_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第十八条（节选）　学校应当全面贯彻国家的教育方针，
正向行为及其限定核对
-/
def check_89d8fa268aac_18 : Rule :=
  ⟨"学校", .duty, (some "全面"), "贯彻", "国家的教育方针"⟩
theorem rule_89d8fa268aac_18 (e : Evidence) :
    review check_89d8fa268aac_18 e = .fulfilled ∨ review check_89d8fa268aac_18 e = .exercised ∨
      review check_89d8fa268aac_18 e = .prohibited ↔ occurred check_89d8fa268aac_18 e :=
  event_iff check_89d8fa268aac_18 e
example : tests check_89d8fa268aac_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第二十九条（节选）　学校应当采取必要措施预防并制止教职员工，
正向行为及其限定核对
-/
def check_89d8fa268aac_29 : Rule :=
  ⟨"学校", .duty, none, "采取", "必要措施预防并制止教职员工"⟩
theorem rule_89d8fa268aac_29 (e : Evidence) :
    review check_89d8fa268aac_29 e = .fulfilled ∨ review check_89d8fa268aac_29 e = .exercised ∨
      review check_89d8fa268aac_29 e = .prohibited ↔ occurred check_89d8fa268aac_29 e :=
  event_iff check_89d8fa268aac_29 e
example : tests check_89d8fa268aac_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第十六条（节选）　父母或者其他家庭成员应当积极参加有关国家机关、企业事业单位、人民团体、社会组织、村（居）民委员会开展的家庭教育指导活动。
正向行为及其限定核对
-/
def check_fa3cc8e38677_16 : Rule :=
  ⟨"父母或者其他家庭成员", .duty, (some "积极"), "参加", "有关国家机关、企业事业单位、人民团体、社会组织、村（居）民委员会开展的家庭教育指导活动"⟩
theorem rule_fa3cc8e38677_16 (e : Evidence) :
    review check_fa3cc8e38677_16 e = .fulfilled ∨ review check_fa3cc8e38677_16 e = .exercised ∨
      review check_fa3cc8e38677_16 e = .prohibited ↔ occurred check_fa3cc8e38677_16 e :=
  event_iff check_fa3cc8e38677_16 e
example : tests check_fa3cc8e38677_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第二十六条（节选）　幼儿园、中小学、中等职业学校应当参与乡镇人民政府、街道办事处（社区）、村（居）民委员会、社会组织和家庭教育服务机构开展家庭教育指导工作。
正向行为及其限定核对
-/
def check_fa3cc8e38677_26 : Rule :=
  ⟨"幼儿园、中小学、中等职业学校", .duty, none, "参与", "乡镇人民政府、街道办事处（社区）、村（居）民委员会、社会组织和家庭教育服务机构开展家庭教育指导工作"⟩
theorem rule_fa3cc8e38677_26 (e : Evidence) :
    review check_fa3cc8e38677_26 e = .fulfilled ∨ review check_fa3cc8e38677_26 e = .exercised ∨
      review check_fa3cc8e38677_26 e = .prohibited ↔ occurred check_fa3cc8e38677_26 e :=
  event_iff check_fa3cc8e38677_26 e
example : tests check_fa3cc8e38677_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第四条（节选）　村民委员会的换届选举工作由省统一部署，省、市（州）、县（市、区）、乡（镇）应当分别建立换届选举领导和工作机制，
正向行为及其限定核对
-/
def check_62ffca8ef43f_4 : Rule :=
  ⟨"村民委员会的换届选举工作由省统一部署，省、市（州）、县（市、区）、乡（镇）", .duty, (some "分别"), "建立", "换届选举领导和工作机制"⟩
theorem rule_62ffca8ef43f_4 (e : Evidence) :
    review check_62ffca8ef43f_4 e = .fulfilled ∨ review check_62ffca8ef43f_4 e = .exercised ∨
      review check_62ffca8ef43f_4 e = .prohibited ↔ occurred check_62ffca8ef43f_4 e :=
  event_iff check_62ffca8ef43f_4 e
example : tests check_62ffca8ef43f_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《贵州省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d103cd0571
原文节选
第七条（节选）　各级人民政府应当做好封山育林规划，
正向行为及其限定核对
-/
def check_b2061f3dfb25_7 : Rule :=
  ⟨"各级人民政府", .duty, none, "做好", "封山育林规划"⟩
theorem rule_b2061f3dfb25_7 (e : Evidence) :
    review check_b2061f3dfb25_7 e = .fulfilled ∨ review check_b2061f3dfb25_7 e = .exercised ∨
      review check_b2061f3dfb25_7 e = .prohibited ↔ occurred check_b2061f3dfb25_7 e :=
  event_iff check_b2061f3dfb25_7 e
example : tests check_b2061f3dfb25_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第三十五条（节选）　村（居）民委员会以及森林林木林地的经营单位或者个人应当做好自防自救工作。
正向行为及其限定核对
-/
def check_ac5a545a3520_35 : Rule :=
  ⟨"村（居）民委员会以及森林林木林地的经营单位或者个人", .duty, none, "做好", "自防自救工作"⟩
theorem rule_ac5a545a3520_35 (e : Evidence) :
    review check_ac5a545a3520_35 e = .fulfilled ∨ review check_ac5a545a3520_35 e = .exercised ∨
      review check_ac5a545a3520_35 e = .prohibited ↔ occurred check_ac5a545a3520_35 e :=
  event_iff check_ac5a545a3520_35 e
example : tests check_ac5a545a3520_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
原文节选
第二十条（节选）　儿童入托、入园前应当进行健康体检。
正向行为及其限定核对
-/
def check_2cdefc8ea881_20 : Rule :=
  ⟨"儿童入托、入园前", .duty, none, "进行", "健康体检"⟩
theorem rule_2cdefc8ea881_20 (e : Evidence) :
    review check_2cdefc8ea881_20 e = .fulfilled ∨ review check_2cdefc8ea881_20 e = .exercised ∨
      review check_2cdefc8ea881_20 e = .prohibited ↔ occurred check_2cdefc8ea881_20 e :=
  event_iff check_2cdefc8ea881_20 e
example : tests check_2cdefc8ea881_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第十一条（节选）　对具备可再生能源利用条件的建筑项目，建设单位应当选择合适的可再生能源，
正向行为及其限定核对
-/
def check_0149c14be79d_11 : Rule :=
  ⟨"对具备可再生能源利用条件的建筑项目，建设单位", .duty, none, "选择", "合适的可再生能源"⟩
theorem rule_0149c14be79d_11 (e : Evidence) :
    review check_0149c14be79d_11 e = .fulfilled ∨ review check_0149c14be79d_11 e = .exercised ∨
      review check_0149c14be79d_11 e = .prohibited ↔ occurred check_0149c14be79d_11 e :=
  event_iff check_0149c14be79d_11 e
example : tests check_0149c14be79d_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文节选
第二十一条（节选）　任何单位和个人不得擅自占用水利工程或者在水利工程管理范围内建设项目及开展经营活动，
禁止行为明示修饰语核对
-/
def check_7a1225cc6167_21 : Rule :=
  ⟨"任何单位和个人", .ban, (some "擅自"), "占用", "水利工程或者在水利工程管理范围内建设项目及开展经营活动"⟩
theorem rule_7a1225cc6167_21 (e : Evidence) :
    review check_7a1225cc6167_21 e = .fulfilled ∨ review check_7a1225cc6167_21 e = .exercised ∨
      review check_7a1225cc6167_21 e = .prohibited ↔ occurred check_7a1225cc6167_21 e :=
  event_iff check_7a1225cc6167_21 e
example : tests check_7a1225cc6167_21 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第二十一条（节选）　在城镇范围内设置弃渣场或者开办取土场、采石场等项目，应当实行严格的监督管理和水土保持方案制度。
正向行为及其限定核对
-/
def check_3fbbf88a4ed3_21 : Rule :=
  ⟨"在城镇范围内设置弃渣场或者开办取土场、采石场等项目，", .duty, none, "实行", "严格的监督管理和水土保持方案制度"⟩
theorem rule_3fbbf88a4ed3_21 (e : Evidence) :
    review check_3fbbf88a4ed3_21 e = .fulfilled ∨ review check_3fbbf88a4ed3_21 e = .exercised ∨
      review check_3fbbf88a4ed3_21 e = .prohibited ↔ occurred check_3fbbf88a4ed3_21 e :=
  event_iff check_3fbbf88a4ed3_21 e
example : tests check_3fbbf88a4ed3_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第二十九条（节选）　生产建设单位对生产建设活动占用的地表土应当进行分层剥离、保存和利用，
正向行为及其限定核对
-/
def check_3fbbf88a4ed3_29 : Rule :=
  ⟨"生产建设单位对生产建设活动占用的地表土", .duty, none, "进行", "分层剥离、保存和利用"⟩
theorem rule_3fbbf88a4ed3_29 (e : Evidence) :
    review check_3fbbf88a4ed3_29 e = .fulfilled ∨ review check_3fbbf88a4ed3_29 e = .exercised ∨
      review check_3fbbf88a4ed3_29 e = .prohibited ↔ occurred check_3fbbf88a4ed3_29 e :=
  event_iff check_3fbbf88a4ed3_29 e
example : tests check_3fbbf88a4ed3_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第五十八条（节选）　在饮用水水源保护区水域内航行或者停泊的船舶，应当使用清洁能源。
正向行为及其限定核对
-/
def check_065fd24002b8_58 : Rule :=
  ⟨"在饮用水水源保护区水域内航行或者停泊的船舶，", .duty, none, "使用", "清洁能源"⟩
theorem rule_065fd24002b8_58 (e : Evidence) :
    review check_065fd24002b8_58 e = .fulfilled ∨ review check_065fd24002b8_58 e = .exercised ∨
      review check_065fd24002b8_58 e = .prohibited ↔ occurred check_065fd24002b8_58 e :=
  event_iff check_065fd24002b8_58 e
example : tests check_065fd24002b8_58 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ae1a94050bc
原文节选
第九条（节选）　水资源保护规划应当服从水资源综合规划，
正向行为及其限定核对
-/
def check_1f2bc661ef49_9 : Rule :=
  ⟨"水资源保护规划", .duty, none, "服从", "水资源综合规划"⟩
theorem rule_1f2bc661ef49_9 (e : Evidence) :
    review check_1f2bc661ef49_9 e = .fulfilled ∨ review check_1f2bc661ef49_9 e = .exercised ∨
      review check_1f2bc661ef49_9 e = .prohibited ↔ occurred check_1f2bc661ef49_9 e :=
  event_iff check_1f2bc661ef49_9 e
example : tests check_1f2bc661ef49_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第四十一条（节选）　船舶所有人或者经营人应当加强对船舶的安全管理，
正向行为及其限定核对
-/
def check_0b4121f8d584_41 : Rule :=
  ⟨"船舶所有人或者经营人", .duty, none, "加强", "对船舶的安全管理"⟩
theorem rule_0b4121f8d584_41 (e : Evidence) :
    review check_0b4121f8d584_41 e = .fulfilled ∨ review check_0b4121f8d584_41 e = .exercised ∨
      review check_0b4121f8d584_41 e = .prohibited ↔ occurred check_0b4121f8d584_41 e :=
  event_iff check_0b4121f8d584_41 e
example : tests check_0b4121f8d584_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第九条（节选）　河道相关专业规划应当服从流域综合规划、区域综合规划，
正向行为及其限定核对
-/
def check_e26f067e61cc_9 : Rule :=
  ⟨"河道相关专业规划", .duty, none, "服从", "流域综合规划、区域综合规划"⟩
theorem rule_e26f067e61cc_9 (e : Evidence) :
    review check_e26f067e61cc_9 e = .fulfilled ∨ review check_e26f067e61cc_9 e = .exercised ∨
      review check_e26f067e61cc_9 e = .prohibited ↔ occurred check_e26f067e61cc_9 e :=
  event_iff check_e26f067e61cc_9 e
example : tests check_e26f067e61cc_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784446fe5162d9
原文节选
第二十五条（节选）　行政机关、社会公共服务机构的公共服务大厅、服务窗口和景区、公园、广场、机场、车站、码头等公共场所管理单位应当利用其公共场所开展公益法治宣传教育。
正向行为及其限定核对
-/
def check_5b26eb0e5cc7_25 : Rule :=
  ⟨"行政机关、社会公共服务机构的公共服务大厅、服务窗口和景区、公园、广场、机场、车站、码头等公共场所管理单位", .duty, none, "利用", "其公共场所开展公益法治宣传教育"⟩
theorem rule_5b26eb0e5cc7_25 (e : Evidence) :
    review check_5b26eb0e5cc7_25 e = .fulfilled ∨ review check_5b26eb0e5cc7_25 e = .exercised ∨
      review check_5b26eb0e5cc7_25 e = .prohibited ↔ occurred check_5b26eb0e5cc7_25 e :=
  event_iff check_5b26eb0e5cc7_25 e
example : tests check_5b26eb0e5cc7_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第五条（节选）　从事测绘活动，应当使用国家规定的测绘基准和测绘系统，
正向行为及其限定核对
-/
def check_67148e06e594_5 : Rule :=
  ⟨"从事测绘活动，", .duty, none, "使用", "国家规定的测绘基准和测绘系统"⟩
theorem rule_67148e06e594_5 (e : Evidence) :
    review check_67148e06e594_5 e = .fulfilled ∨ review check_67148e06e594_5 e = .exercised ∨
      review check_67148e06e594_5 e = .prohibited ↔ occurred check_67148e06e594_5 e :=
  event_iff check_67148e06e594_5 e
example : tests check_67148e06e594_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第五十五条（节选）　任何组织和个人不得捏造事实诬陷他人、实施敲诈勒索，
禁止行为与对象同案核对
-/
def check_e89378e5bdcf_55 : Rule :=
  ⟨"任何组织和个人", .ban, none, "捏造", "事实诬陷他人、实施敲诈勒索"⟩
theorem rule_e89378e5bdcf_55 (e : Evidence) :
    review check_e89378e5bdcf_55 e = .fulfilled ∨ review check_e89378e5bdcf_55 e = .exercised ∨
      review check_e89378e5bdcf_55 e = .prohibited ↔ occurred check_e89378e5bdcf_55 e :=
  event_iff check_e89378e5bdcf_55 e
example : tests check_e89378e5bdcf_55 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《贵州省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e2568447e
原文节选
第十条（节选）　所有单位和个人均应当自觉维护公共卫生和卫生设施，
正向行为及其限定核对
-/
def check_75633743746a_10 : Rule :=
  ⟨"所有单位和个人均", .duty, (some "自觉"), "维护", "公共卫生和卫生设施"⟩
theorem rule_75633743746a_10 (e : Evidence) :
    review check_75633743746a_10 e = .fulfilled ∨ review check_75633743746a_10 e = .exercised ∨
      review check_75633743746a_10 e = .prohibited ↔ occurred check_75633743746a_10 e :=
  event_iff check_75633743746a_10 e
example : tests check_75633743746a_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第二十二条（节选）　建设单位、物业服务人应当协助首次业主大会会议筹备组开展工作，
正向行为及其限定核对
-/
def check_6294190bf7d2_22 : Rule :=
  ⟨"建设单位、物业服务人", .duty, none, "协助", "首次业主大会会议筹备组开展工作"⟩
theorem rule_6294190bf7d2_22 (e : Evidence) :
    review check_6294190bf7d2_22 e = .fulfilled ∨ review check_6294190bf7d2_22 e = .exercised ∨
      review check_6294190bf7d2_22 e = .prohibited ↔ occurred check_6294190bf7d2_22 e :=
  event_iff check_6294190bf7d2_22 e
example : tests check_6294190bf7d2_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第三十二条（节选）　街道办事处或者乡镇人民政府应当指导业主委员会成员和候补成员候选人的推荐工作。
正向行为及其限定核对
-/
def check_6294190bf7d2_32 : Rule :=
  ⟨"街道办事处或者乡镇人民政府", .duty, none, "指导", "业主委员会成员和候补成员候选人的推荐工作"⟩
theorem rule_6294190bf7d2_32 (e : Evidence) :
    review check_6294190bf7d2_32 e = .fulfilled ∨ review check_6294190bf7d2_32 e = .exercised ∨
      review check_6294190bf7d2_32 e = .prohibited ↔ occurred check_6294190bf7d2_32 e :=
  event_iff check_6294190bf7d2_32 e
example : tests check_6294190bf7d2_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第六十六条（节选）　物业管理区域内规划用于停放车辆的车位（库）能够满足业主停车需要的，未经业主共同决定，不得占用业主共有道路或者其他相关场地设置车位。
禁止行为与对象同案核对
-/
def check_6294190bf7d2_66 : Rule :=
  ⟨"物业管理区域内规划用于停放车辆的车位（库）能够满足业主停车需要的，未经业主共同决定，", .ban, none, "占用", "业主共有道路或者其他相关场地设置车位"⟩
theorem rule_6294190bf7d2_66 (e : Evidence) :
    review check_6294190bf7d2_66 e = .fulfilled ∨ review check_6294190bf7d2_66 e = .exercised ∨
      review check_6294190bf7d2_66 e = .prohibited ↔ occurred check_6294190bf7d2_66 e :=
  event_iff check_6294190bf7d2_66 e
example : tests check_6294190bf7d2_66 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第四十条（节选）　实施电梯检验的机构及其从业人员不得从事电梯生产、销售，
禁止行为与对象同案核对
-/
def check_66b9ba44518c_40 : Rule :=
  ⟨"实施电梯检验的机构及其从业人员", .ban, none, "从事", "电梯生产、销售"⟩
theorem rule_66b9ba44518c_40 (e : Evidence) :
    review check_66b9ba44518c_40 e = .fulfilled ∨ review check_66b9ba44518c_40 e = .exercised ∨
      review check_66b9ba44518c_40 e = .prohibited ↔ occurred check_66b9ba44518c_40 e :=
  event_iff check_66b9ba44518c_40 e
example : tests check_66b9ba44518c_40 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第三十五条（节选）　各级人民政府及其有关部门、人民法院、人民检察院、人民团体、村（居）民委员会和其他组织开展矛盾纠纷多元化解工作，应当自觉接受社会监督。
正向行为及其限定核对
-/
def check_5c30ecbae853_35 : Rule :=
  ⟨"各级人民政府及其有关部门、人民法院、人民检察院、人民团体、村（居）民委员会和其他组织开展矛盾纠纷多元化解工作，", .duty, (some "自觉"), "接受", "社会监督"⟩
theorem rule_5c30ecbae853_35 (e : Evidence) :
    review check_5c30ecbae853_35 e = .fulfilled ∨ review check_5c30ecbae853_35 e = .exercised ∨
      review check_5c30ecbae853_35 e = .prohibited ↔ occurred check_5c30ecbae853_35 e :=
  event_iff check_5c30ecbae853_35 e
example : tests check_5c30ecbae853_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第三十八条（节选）　采矿权人开采矿产资源应当加强地质灾害防治，
正向行为及其限定核对
-/
def check_7d8b127ab40a_38 : Rule :=
  ⟨"采矿权人开采矿产资源", .duty, none, "加强", "地质灾害防治"⟩
theorem rule_7d8b127ab40a_38 (e : Evidence) :
    review check_7d8b127ab40a_38 e = .fulfilled ∨ review check_7d8b127ab40a_38 e = .exercised ∨
      review check_7d8b127ab40a_38 e = .prohibited ↔ occurred check_7d8b127ab40a_38 e :=
  event_iff check_7d8b127ab40a_38 e
example : tests check_7d8b127ab40a_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第八条（节选）　流入饮用水水源二级保护区的水质应当达到省人民政府规定的水功能区标准。
正向行为及其限定核对
-/
def check_cc8208665eda_8 : Rule :=
  ⟨"流入饮用水水源二级保护区的水质", .duty, none, "达到", "省人民政府规定的水功能区标准"⟩
theorem rule_cc8208665eda_8 (e : Evidence) :
    review check_cc8208665eda_8 e = .fulfilled ∨ review check_cc8208665eda_8 e = .exercised ∨
      review check_cc8208665eda_8 e = .prohibited ↔ occurred check_cc8208665eda_8 e :=
  event_iff check_cc8208665eda_8 e
example : tests check_cc8208665eda_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第三十条（节选）　在两湖流域的城镇应当建设污水和垃圾集中处理设施，
正向行为及其限定核对
-/
def check_cc8208665eda_30 : Rule :=
  ⟨"在两湖流域的城镇", .duty, none, "建设", "污水和垃圾集中处理设施"⟩
theorem rule_cc8208665eda_30 (e : Evidence) :
    review check_cc8208665eda_30 e = .fulfilled ∨ review check_cc8208665eda_30 e = .exercised ∨
      review check_cc8208665eda_30 e = .prohibited ↔ occurred check_cc8208665eda_30 e :=
  event_iff check_cc8208665eda_30 e
example : tests check_cc8208665eda_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第五条（节选）　各级人民政府应当维护统计机构和统计人员依法独立行使职权，
正向行为及其限定核对
-/
def check_5cb2b48239ab_5 : Rule :=
  ⟨"各级人民政府", .duty, none, "维护", "统计机构和统计人员依法独立行使职权"⟩
theorem rule_5cb2b48239ab_5 (e : Evidence) :
    review check_5cb2b48239ab_5 e = .fulfilled ∨ review check_5cb2b48239ab_5 e = .exercised ∨
      review check_5cb2b48239ab_5 e = .prohibited ↔ occurred check_5cb2b48239ab_5 e :=
  event_iff check_5cb2b48239ab_5 e
example : tests check_5cb2b48239ab_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第八条（节选）　农村宜林宜草荒山、荒地、半石山、疏林地、灌丛地、牧草地和村旁、宅旁、水旁、路旁的空隙地以及废弃工矿区，应当纳入绿化规划。
正向行为及其限定核对
-/
def check_e9f8a6ff89a5_8 : Rule :=
  ⟨"农村宜林宜草荒山、荒地、半石山、疏林地、灌丛地、牧草地和村旁、宅旁、水旁、路旁的空隙地以及废弃工矿区，", .duty, none, "纳入", "绿化规划"⟩
theorem rule_e9f8a6ff89a5_8 (e : Evidence) :
    review check_e9f8a6ff89a5_8 e = .fulfilled ∨ review check_e9f8a6ff89a5_8 e = .exercised ∨
      review check_e9f8a6ff89a5_8 e = .prohibited ↔ occurred check_e9f8a6ff89a5_8 e :=
  event_iff check_e9f8a6ff89a5_8 e
example : tests check_e9f8a6ff89a5_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文节选
第二十四条（节选）　洗车、水上娱乐业、人造滑雪场等高耗水用水行业，应当采用低耗水和循环用水等节水技术、设备和设施。
正向行为及其限定核对
-/
def check_ee156d4894e9_24 : Rule :=
  ⟨"洗车、水上娱乐业、人造滑雪场等高耗水用水行业，", .duty, none, "采用", "低耗水和循环用水等节水技术、设备和设施"⟩
theorem rule_ee156d4894e9_24 (e : Evidence) :
    review check_ee156d4894e9_24 e = .fulfilled ∨ review check_ee156d4894e9_24 e = .exercised ∨
      review check_ee156d4894e9_24 e = .prohibited ↔ occurred check_ee156d4894e9_24 e :=
  event_iff check_ee156d4894e9_24 e
example : tests check_ee156d4894e9_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ced66cfba6c82
原文节选
第十五条（节选）　县级人大常委会召开常务委员会会议，应当安排不是县级人大常委会组成人员的街道人大工委主任或者副主任列席。
正向行为及其限定核对
-/
def check_50b3d0a9dc2a_15 : Rule :=
  ⟨"县级人大常委会召开常务委员会会议，", .duty, none, "安排", "不是县级人大常委会组成人员的街道人大工委主任或者副主任列席"⟩
theorem rule_50b3d0a9dc2a_15 (e : Evidence) :
    review check_50b3d0a9dc2a_15 e = .fulfilled ∨ review check_50b3d0a9dc2a_15 e = .exercised ∨
      review check_50b3d0a9dc2a_15 e = .prohibited ↔ occurred check_50b3d0a9dc2a_15 e :=
  event_iff check_50b3d0a9dc2a_15 e
example : tests check_50b3d0a9dc2a_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ced66cfba6c82
原文节选
第十七条（节选）　街道人大工委的工作经费，应当纳入县级财政预算予以保障。
正向行为及其限定核对
-/
def check_50b3d0a9dc2a_17 : Rule :=
  ⟨"街道人大工委的工作经费，", .duty, none, "纳入", "县级财政预算予以保障"⟩
theorem rule_50b3d0a9dc2a_17 (e : Evidence) :
    review check_50b3d0a9dc2a_17 e = .fulfilled ∨ review check_50b3d0a9dc2a_17 e = .exercised ∨
      review check_50b3d0a9dc2a_17 e = .prohibited ↔ occurred check_50b3d0a9dc2a_17 e :=
  event_iff check_50b3d0a9dc2a_17 e
example : tests check_50b3d0a9dc2a_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文节选
第二十六条（节选）　为社会提供公证数据的产品质量检验机构和计量中介服务检测机构，应当取得市、州人民政府市场监督管理部门颁发的计量认证合格证书。
正向行为及其限定核对
-/
def check_ecb8dece76b6_26 : Rule :=
  ⟨"为社会提供公证数据的产品质量检验机构和计量中介服务检测机构，", .duty, none, "取得", "市、州人民政府市场监督管理部门颁发的计量认证合格证书"⟩
theorem rule_ecb8dece76b6_26 (e : Evidence) :
    review check_ecb8dece76b6_26 e = .fulfilled ∨ review check_ecb8dece76b6_26 e = .exercised ∨
      review check_ecb8dece76b6_26 e = .prohibited ↔ occurred check_ecb8dece76b6_26 e :=
  event_iff check_ecb8dece76b6_26 e
example : tests check_ecb8dece76b6_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第三十九条（节选）　在赤水河流域内实施的建设项目，应当符合区域用水总量和消耗强度控制指标，
正向行为及其限定核对
-/
def check_346715be7abf_39 : Rule :=
  ⟨"在赤水河流域内实施的建设项目，", .duty, none, "符合", "区域用水总量和消耗强度控制指标"⟩
theorem rule_346715be7abf_39 (e : Evidence) :
    review check_346715be7abf_39 e = .fulfilled ∨ review check_346715be7abf_39 e = .exercised ∨
      review check_346715be7abf_39 e = .prohibited ↔ occurred check_346715be7abf_39 e :=
  event_iff check_346715be7abf_39 e
example : tests check_346715be7abf_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第七条（节选）　从事道路运输经营及道路运输相关业务应当具备国家规定的条件，
正向行为及其限定核对
-/
def check_af7c70afe5e8_7 : Rule :=
  ⟨"从事道路运输经营及道路运输相关业务", .duty, none, "具备", "国家规定的条件"⟩
theorem rule_af7c70afe5e8_7 (e : Evidence) :
    review check_af7c70afe5e8_7 e = .fulfilled ∨ review check_af7c70afe5e8_7 e = .exercised ∨
      review check_af7c70afe5e8_7 e = .prohibited ↔ occurred check_af7c70afe5e8_7 e :=
  event_iff check_af7c70afe5e8_7 e
example : tests check_af7c70afe5e8_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第三十四条（节选）　机动车驾驶培训教练员应当符合国务院交通运输行政主管部门规定的从业资格条件，
正向行为及其限定核对
-/
def check_af7c70afe5e8_34 : Rule :=
  ⟨"机动车驾驶培训教练员", .duty, none, "符合", "国务院交通运输行政主管部门规定的从业资格条件"⟩
theorem rule_af7c70afe5e8_34 (e : Evidence) :
    review check_af7c70afe5e8_34 e = .fulfilled ∨ review check_af7c70afe5e8_34 e = .exercised ∨
      review check_af7c70afe5e8_34 e = .prohibited ↔ occurred check_af7c70afe5e8_34 e :=
  event_iff check_af7c70afe5e8_34 e
example : tests check_af7c70afe5e8_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第八条（节选）　任何单位或者个人不得损毁邮政设施或者影响邮政设施的正常使用，
禁止行为与对象同案核对
-/
def check_9f258ebe6e1e_8 : Rule :=
  ⟨"任何单位或者个人", .ban, none, "损毁", "邮政设施或者影响邮政设施的正常使用"⟩
theorem rule_9f258ebe6e1e_8 (e : Evidence) :
    review check_9f258ebe6e1e_8 e = .fulfilled ∨ review check_9f258ebe6e1e_8 e = .exercised ∨
      review check_9f258ebe6e1e_8 e = .prohibited ↔ occurred check_9f258ebe6e1e_8 e :=
  event_iff check_9f258ebe6e1e_8 e
example : tests check_9f258ebe6e1e_8 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第二十六条（节选）　采取承包、租赁、股份制等方式经营与防洪有关的水工程设施，经营者必须服从有管辖权的人民政府防汛指挥机构的统一管理和防汛调度，
正向行为及其限定核对
-/
def check_a817a50ad380_26 : Rule :=
  ⟨"采取承包、租赁、股份制等方式经营与防洪有关的水工程设施，经营者", .duty, none, "服从", "有管辖权的人民政府防汛指挥机构的统一管理和防汛调度"⟩
theorem rule_a817a50ad380_26 (e : Evidence) :
    review check_a817a50ad380_26 e = .fulfilled ∨ review check_a817a50ad380_26 e = .exercised ∨
      review check_a817a50ad380_26 e = .prohibited ↔ occurred check_a817a50ad380_26 e :=
  event_iff check_a817a50ad380_26 e
example : tests check_a817a50ad380_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第十一条（节选）　开展非物质文化遗产的调查、考察、采访和实物征集等活动时，应当征得被调查对象同意，
正向行为及其限定核对
-/
def check_7fb59c48724e_11 : Rule :=
  ⟨"开展非物质文化遗产的调查、考察、采访和实物征集等活动时，", .duty, none, "征得", "被调查对象同意"⟩
theorem rule_7fb59c48724e_11 (e : Evidence) :
    review check_7fb59c48724e_11 e = .fulfilled ∨ review check_7fb59c48724e_11 e = .exercised ∨
      review check_7fb59c48724e_11 e = .prohibited ↔ occurred check_7fb59c48724e_11 e :=
  event_iff check_7fb59c48724e_11 e
example : tests check_7fb59c48724e_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第十八条（节选）　列入非物质文化遗产代表性项目名录的项目，文化主管部门应当确定相应的保护责任单位；
正向行为及其限定核对
-/
def check_7fb59c48724e_18 : Rule :=
  ⟨"列入非物质文化遗产代表性项目名录的项目，文化主管部门", .duty, none, "确定", "相应的保护责任单位"⟩
theorem rule_7fb59c48724e_18 (e : Evidence) :
    review check_7fb59c48724e_18 e = .fulfilled ∨ review check_7fb59c48724e_18 e = .exercised ∨
      review check_7fb59c48724e_18 e = .prohibited ↔ occurred check_7fb59c48724e_18 e :=
  event_iff check_7fb59c48724e_18 e
example : tests check_7fb59c48724e_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
