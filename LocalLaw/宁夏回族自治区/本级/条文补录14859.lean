import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第二十八条（节选）　价格认定机构对价格不明或者存有争议的涉案物品以及行政征收、购买公共服务等活动中的商品和服务，应当依法进行价格认定。
正向行为及其限定核对
-/
def check_3496d91579d0_28 : Rule :=
  ⟨"价格认定机构对价格不明或者存有争议的涉案物品以及行政征收、购买公共服务等活动中的商品和服务，", .duty, (some "依法"), "进行", "价格认定"⟩
theorem rule_3496d91579d0_28 (e : Evidence) :
    review check_3496d91579d0_28 e = .fulfilled ∨ review check_3496d91579d0_28 e = .exercised ∨
      review check_3496d91579d0_28 e = .prohibited ↔ occurred check_3496d91579d0_28 e :=
  event_iff check_3496d91579d0_28 e
example : tests check_3496d91579d0_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第十七条（节选）　农业机械行政主管部门、市场监督管理部门应当加强对农业机械产品质量、维修质量、安全生产和作业质量的监督管理，
正向行为及其限定核对
-/
def check_7e82613b92be_17 : Rule :=
  ⟨"农业机械行政主管部门、市场监督管理部门", .duty, none, "加强", "对农业机械产品质量、维修质量、安全生产和作业质量的监督管理"⟩
theorem rule_7e82613b92be_17 (e : Evidence) :
    review check_7e82613b92be_17 e = .fulfilled ∨ review check_7e82613b92be_17 e = .exercised ∨
      review check_7e82613b92be_17 e = .prohibited ↔ occurred check_7e82613b92be_17 e :=
  event_iff check_7e82613b92be_17 e
example : tests check_7e82613b92be_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第十九条（节选）　自治区人民政府农业机械行政主管部门应当建立健全农业机械质量调查制度，
正向行为及其限定核对
-/
def check_7e82613b92be_19 : Rule :=
  ⟨"自治区人民政府农业机械行政主管部门", .duty, none, "建立健全", "农业机械质量调查制度"⟩
theorem rule_7e82613b92be_19 (e : Evidence) :
    review check_7e82613b92be_19 e = .fulfilled ∨ review check_7e82613b92be_19 e = .exercised ∨
      review check_7e82613b92be_19 e = .prohibited ↔ occurred check_7e82613b92be_19 e :=
  event_iff check_7e82613b92be_19 e
example : tests check_7e82613b92be_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第五十条（节选）　给劳动者造成经济损失的，应当依法承担赔偿责任。
正向行为及其限定核对
-/
def check_99e644f36e45_50 : Rule :=
  ⟨"给劳动者造成经济损失的，", .duty, (some "依法"), "承担", "赔偿责任"⟩
theorem rule_99e644f36e45_50 (e : Evidence) :
    review check_99e644f36e45_50 e = .fulfilled ∨ review check_99e644f36e45_50 e = .exercised ∨
      review check_99e644f36e45_50 e = .prohibited ↔ occurred check_99e644f36e45_50 e :=
  event_iff check_99e644f36e45_50 e
example : tests check_99e644f36e45_50 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《宁夏回族自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01639107d449534b
原文节选
第六条（节选）　自治区和市、县（市、区）应当确定相应机构，
正向行为及其限定核对
-/
def check_09f06efc14a4_6 : Rule :=
  ⟨"自治区和市、县（市、区）", .duty, none, "确定", "相应机构"⟩
theorem rule_09f06efc14a4_6 (e : Evidence) :
    review check_09f06efc14a4_6 e = .fulfilled ∨ review check_09f06efc14a4_6 e = .exercised ∨
      review check_09f06efc14a4_6 e = .prohibited ↔ occurred check_09f06efc14a4_6 e :=
  event_iff check_09f06efc14a4_6 e
example : tests check_09f06efc14a4_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第十一条（节选）　经营者不得擅自使用知名商品特有的名称、包装、装潢，
禁止行为明示修饰语核对
-/
def check_3d6bc906a97c_11 : Rule :=
  ⟨"经营者", .ban, (some "擅自"), "使用", "知名商品特有的名称、包装、装潢"⟩
theorem rule_3d6bc906a97c_11 (e : Evidence) :
    review check_3d6bc906a97c_11 e = .fulfilled ∨ review check_3d6bc906a97c_11 e = .exercised ∨
      review check_3d6bc906a97c_11 e = .prohibited ↔ occurred check_3d6bc906a97c_11 e :=
  event_iff check_3d6bc906a97c_11 e
example : tests check_3d6bc906a97c_11 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf
原文节选
第五条（节选）　教师应当全面贯彻党的教育方针，
正向行为及其限定核对
-/
def check_0b1039559448_5 : Rule :=
  ⟨"教师", .duty, (some "全面"), "贯彻", "党的教育方针"⟩
theorem rule_0b1039559448_5 (e : Evidence) :
    review check_0b1039559448_5 e = .fulfilled ∨ review check_0b1039559448_5 e = .exercised ∨
      review check_0b1039559448_5 e = .prohibited ↔ occurred check_0b1039559448_5 e :=
  event_iff check_0b1039559448_5 e
example : tests check_0b1039559448_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第十四条（节选）　技术商品的广告宣传，必须符合《中华人民共和国广告法》的有关规定，
正向行为及其限定核对
-/
def check_3a00ab540ea8_14 : Rule :=
  ⟨"技术商品的广告宣传，", .duty, none, "符合", "《中华人民共和国广告法》的有关规定"⟩
theorem rule_3a00ab540ea8_14 (e : Evidence) :
    review check_3a00ab540ea8_14 e = .fulfilled ∨ review check_3a00ab540ea8_14 e = .exercised ∨
      review check_3a00ab540ea8_14 e = .prohibited ↔ occurred check_3a00ab540ea8_14 e :=
  event_iff check_3a00ab540ea8_14 e
example : tests check_3a00ab540ea8_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第二十四条（节选）　通行收费公路的货运车辆，其通行费可以采用计重收费的方式收取，
可选行为及其限定核对
-/
def check_7c328f5835db_24 : Rule :=
  ⟨"通行收费公路的货运车辆，其通行费", .option, none, "采用", "计重收费的方式收取"⟩
theorem rule_7c328f5835db_24 (e : Evidence) :
    review check_7c328f5835db_24 e = .fulfilled ∨ review check_7c328f5835db_24 e = .exercised ∨
      review check_7c328f5835db_24 e = .prohibited ↔ occurred check_7c328f5835db_24 e :=
  event_iff check_7c328f5835db_24 e
example : tests check_7c328f5835db_24 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第二十九条（节选）　收费公路经营管理者应当加强对收费站工作人员的业务培训，
正向行为及其限定核对
-/
def check_7c328f5835db_29 : Rule :=
  ⟨"收费公路经营管理者", .duty, none, "加强", "对收费站工作人员的业务培训"⟩
theorem rule_7c328f5835db_29 (e : Evidence) :
    review check_7c328f5835db_29 e = .fulfilled ∨ review check_7c328f5835db_29 e = .exercised ∨
      review check_7c328f5835db_29 e = .prohibited ↔ occurred check_7c328f5835db_29 e :=
  event_iff check_7c328f5835db_29 e
example : tests check_7c328f5835db_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第十三条（节选）　国家机关、社会团体、企业事业单位和其他组织应当建立健全法制宣传教育工作机构，
正向行为及其限定核对
-/
def check_e83f645c482c_13 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和其他组织", .duty, none, "建立健全", "法制宣传教育工作机构"⟩
theorem rule_e83f645c482c_13 (e : Evidence) :
    review check_e83f645c482c_13 e = .fulfilled ∨ review check_e83f645c482c_13 e = .exercised ∨
      review check_e83f645c482c_13 e = .prohibited ↔ occurred check_e83f645c482c_13 e :=
  event_iff check_e83f645c482c_13 e
example : tests check_e83f645c482c_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
原文节选
第九条（节选）　统计人员应当保持相对稳定，
正向行为及其限定核对
-/
def check_08ed4e88bc27_9 : Rule :=
  ⟨"统计人员", .duty, none, "保持", "相对稳定"⟩
theorem rule_08ed4e88bc27_9 (e : Evidence) :
    review check_08ed4e88bc27_9 e = .fulfilled ∨ review check_08ed4e88bc27_9 e = .exercised ∨
      review check_08ed4e88bc27_9 e = .prohibited ↔ occurred check_08ed4e88bc27_9 e :=
  event_iff check_08ed4e88bc27_9 e
example : tests check_08ed4e88bc27_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
原文节选
第二十条（节选）　统计工作应当接受社会的监督，
正向行为及其限定核对
-/
def check_08ed4e88bc27_20 : Rule :=
  ⟨"统计工作", .duty, none, "接受", "社会的监督"⟩
theorem rule_08ed4e88bc27_20 (e : Evidence) :
    review check_08ed4e88bc27_20 e = .fulfilled ∨ review check_08ed4e88bc27_20 e = .exercised ∨
      review check_08ed4e88bc27_20 e = .prohibited ↔ occurred check_08ed4e88bc27_20 e :=
  event_iff check_08ed4e88bc27_20 e
example : tests check_08ed4e88bc27_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第二十八条（节选）　实施进口安全质量许可制度的进口商品，必须取得国家商检部门的进口安全质量许可证书，
正向行为及其限定核对
-/
def check_f48e19602511_28 : Rule :=
  ⟨"实施进口安全质量许可制度的进口商品，", .duty, none, "取得", "国家商检部门的进口安全质量许可证书"⟩
theorem rule_f48e19602511_28 (e : Evidence) :
    review check_f48e19602511_28 e = .fulfilled ∨ review check_f48e19602511_28 e = .exercised ∨
      review check_f48e19602511_28 e = .prohibited ↔ occurred check_f48e19602511_28 e :=
  event_iff check_f48e19602511_28 e
example : tests check_f48e19602511_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
