import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第二十条（节选）　自贸试验区应当优化口岸营商环境，
正向行为及其限定核对
-/
def check_13bb0ee18277_20 : Rule :=
  ⟨"自贸试验区", .duty, none, "优化", "口岸营商环境"⟩
theorem rule_13bb0ee18277_20 (e : Evidence) :
    review check_13bb0ee18277_20 e = .fulfilled ∨ review check_13bb0ee18277_20 e = .exercised ∨
      review check_13bb0ee18277_20 e = .prohibited ↔ occurred check_13bb0ee18277_20 e :=
  event_iff check_13bb0ee18277_20 e
example : tests check_13bb0ee18277_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第五十三条（节选）　市、区县（自治县）人民政府及有关部门制定涉及中小企业发展的政府规章、规范性文件以及相关政策措施，应当充分听取中小企业以及行业协会、商会的意见。
正向行为及其限定核对
-/
def check_01a011b1d5d0_53 : Rule :=
  ⟨"市、区县（自治县）人民政府及有关部门制定涉及中小企业发展的政府规章、规范性文件以及相关政策措施，", .duty, (some "充分"), "听取", "中小企业以及行业协会、商会的意见"⟩
theorem rule_01a011b1d5d0_53 (e : Evidence) :
    review check_01a011b1d5d0_53 e = .fulfilled ∨ review check_01a011b1d5d0_53 e = .exercised ∨
      review check_01a011b1d5d0_53 e = .prohibited ↔ occurred check_01a011b1d5d0_53 e :=
  event_iff check_01a011b1d5d0_53 e
example : tests check_01a011b1d5d0_53 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第三十三条（节选）　教师在教育教学工作中应当保护学生人身安全，
正向行为及其限定核对
-/
def check_309203bf7c3a_33 : Rule :=
  ⟨"教师在教育教学工作中", .duty, none, "保护", "学生人身安全"⟩
theorem rule_309203bf7c3a_33 (e : Evidence) :
    review check_309203bf7c3a_33 e = .fulfilled ∨ review check_309203bf7c3a_33 e = .exercised ∨
      review check_309203bf7c3a_33 e = .prohibited ↔ occurred check_309203bf7c3a_33 e :=
  event_iff check_309203bf7c3a_33 e
example : tests check_309203bf7c3a_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第四十八条（节选）　乡、民族乡、镇人民代表大会代表应当出席本级人民代表大会会议。
正向行为及其限定核对
-/
def check_2469a33f4d6e_48 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会代表", .duty, none, "出席", "本级人民代表大会会议"⟩
theorem rule_2469a33f4d6e_48 (e : Evidence) :
    review check_2469a33f4d6e_48 e = .fulfilled ∨ review check_2469a33f4d6e_48 e = .exercised ∨
      review check_2469a33f4d6e_48 e = .prohibited ↔ occurred check_2469a33f4d6e_48 e :=
  event_iff check_2469a33f4d6e_48 e
example : tests check_2469a33f4d6e_48 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第八条（节选）　市和区县（自治县）人民政府或有关行政部门对成绩显著的人民调解委员会和人民调解员应当予以表彰和奖励。
正向行为及其限定核对
-/
def check_d7c2c61d3d90_8 : Rule :=
  ⟨"市和区县（自治县）人民政府或有关行政部门对成绩显著的人民调解委员会和人民调解员", .duty, none, "予以", "表彰和奖励"⟩
theorem rule_d7c2c61d3d90_8 (e : Evidence) :
    review check_d7c2c61d3d90_8 e = .fulfilled ∨ review check_d7c2c61d3d90_8 e = .exercised ∨
      review check_d7c2c61d3d90_8 e = .prohibited ↔ occurred check_d7c2c61d3d90_8 e :=
  event_iff check_d7c2c61d3d90_8 e
example : tests check_d7c2c61d3d90_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第四十条（节选）　市、区县（自治县）人民政府有关部门应当宣传各类优惠政策，
正向行为及其限定核对
-/
def check_6021afe05ab6_40 : Rule :=
  ⟨"市、区县（自治县）人民政府有关部门", .duty, none, "宣传", "各类优惠政策"⟩
theorem rule_6021afe05ab6_40 (e : Evidence) :
    review check_6021afe05ab6_40 e = .fulfilled ∨ review check_6021afe05ab6_40 e = .exercised ∨
      review check_6021afe05ab6_40 e = .prohibited ↔ occurred check_6021afe05ab6_40 e :=
  event_iff check_6021afe05ab6_40 e
example : tests check_6021afe05ab6_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175549c5e5021f4
原文节选
第六条（节选）　全社会都应当支持公共场所控制吸烟工作。
正向行为及其限定核对
-/
def check_7f803890da3c_6 : Rule :=
  ⟨"全社会都", .duty, none, "支持", "公共场所控制吸烟工作"⟩
theorem rule_7f803890da3c_6 (e : Evidence) :
    review check_7f803890da3c_6 e = .fulfilled ∨ review check_7f803890da3c_6 e = .exercised ∨
      review check_7f803890da3c_6 e = .prohibited ↔ occurred check_7f803890da3c_6 e :=
  event_iff check_7f803890da3c_6 e
example : tests check_7f803890da3c_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第十一条（节选）　公共汽车客运服务设施建设年度计划应当纳入发展改革部门的年度投资计划，
正向行为及其限定核对
-/
def check_e8bbcef12b25_11 : Rule :=
  ⟨"公共汽车客运服务设施建设年度计划", .duty, none, "纳入", "发展改革部门的年度投资计划"⟩
theorem rule_e8bbcef12b25_11 (e : Evidence) :
    review check_e8bbcef12b25_11 e = .fulfilled ∨ review check_e8bbcef12b25_11 e = .exercised ∨
      review check_e8bbcef12b25_11 e = .prohibited ↔ occurred check_e8bbcef12b25_11 e :=
  event_iff check_e8bbcef12b25_11 e
example : tests check_e8bbcef12b25_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文节选
第十一条（节选）　公园的规划编制工作应当委托具有相应规划设计资质的单位承担。
正向行为及其限定核对
-/
def check_52d3e02b61e6_11 : Rule :=
  ⟨"公园的规划编制工作", .duty, none, "委托", "具有相应规划设计资质的单位承担"⟩
theorem rule_52d3e02b61e6_11 (e : Evidence) :
    review check_52d3e02b61e6_11 e = .fulfilled ∨ review check_52d3e02b61e6_11 e = .exercised ∨
      review check_52d3e02b61e6_11 e = .prohibited ↔ occurred check_52d3e02b61e6_11 e :=
  event_iff check_52d3e02b61e6_11 e
example : tests check_52d3e02b61e6_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文节选
第十五条（节选）　公园建设项目的设计方案应符合批准的公园的总体规划、详细规划，符合国家有关技术标准和规范，承担设计的单位必须具有相应资质。
正向行为及其限定核对
-/
def check_52d3e02b61e6_15 : Rule :=
  ⟨"公园建设项目的设计方案应符合批准的公园的总体规划、详细规划，符合国家有关技术标准和规范，承担设计的单位", .duty, none, "具有", "相应资质"⟩
theorem rule_52d3e02b61e6_15 (e : Evidence) :
    review check_52d3e02b61e6_15 e = .fulfilled ∨ review check_52d3e02b61e6_15 e = .exercised ∨
      review check_52d3e02b61e6_15 e = .prohibited ↔ occurred check_52d3e02b61e6_15 e :=
  event_iff check_52d3e02b61e6_15 e
example : tests check_52d3e02b61e6_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文节选
第二十条（节选）　任何单位和个人不得侵占公园绿地，
禁止行为与对象同案核对
-/
def check_52d3e02b61e6_20 : Rule :=
  ⟨"任何单位和个人", .ban, none, "侵占", "公园绿地"⟩
theorem rule_52d3e02b61e6_20 (e : Evidence) :
    review check_52d3e02b61e6_20 e = .fulfilled ∨ review check_52d3e02b61e6_20 e = .exercised ∨
      review check_52d3e02b61e6_20 e = .prohibited ↔ occurred check_52d3e02b61e6_20 e :=
  event_iff check_52d3e02b61e6_20 e
example : tests check_52d3e02b61e6_20 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第十九条（节选）　市、区县（自治县）人民政府应当支持举办农业机械化科技产品展览会、演示会或者技术交流研讨活动。
正向行为及其限定核对
-/
def check_546193f402a3_19 : Rule :=
  ⟨"市、区县（自治县）人民政府", .duty, none, "支持", "举办农业机械化科技产品展览会、演示会或者技术交流研讨活动"⟩
theorem rule_546193f402a3_19 (e : Evidence) :
    review check_546193f402a3_19 e = .fulfilled ∨ review check_546193f402a3_19 e = .exercised ∨
      review check_546193f402a3_19 e = .prohibited ↔ occurred check_546193f402a3_19 e :=
  event_iff check_546193f402a3_19 e
example : tests check_546193f402a3_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751a5f4d5a60
原文节选
第八条（节选）　任何组织和个人不得强制农村集体经济组织捐赠款物、购买保险、提供担保，
禁止行为与对象同案核对
-/
def check_10fd189dace9_8 : Rule :=
  ⟨"任何组织和个人", .ban, none, "强制", "农村集体经济组织捐赠款物、购买保险、提供担保"⟩
theorem rule_10fd189dace9_8 (e : Evidence) :
    review check_10fd189dace9_8 e = .fulfilled ∨ review check_10fd189dace9_8 e = .exercised ∨
      review check_10fd189dace9_8 e = .prohibited ↔ occurred check_10fd189dace9_8 e :=
  event_iff check_10fd189dace9_8 e
example : tests check_10fd189dace9_8 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《重庆市厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875f33133d4
原文节选
第六条（节选）　市和区县（自治县）应当确定相应机构，
正向行为及其限定核对
-/
def check_1a19c28aa345_6 : Rule :=
  ⟨"市和区县（自治县）", .duty, none, "确定", "相应机构"⟩
theorem rule_1a19c28aa345_6 (e : Evidence) :
    review check_1a19c28aa345_6 e = .fulfilled ∨ review check_1a19c28aa345_6 e = .exercised ∨
      review check_1a19c28aa345_6 e = .prohibited ↔ occurred check_1a19c28aa345_6 e :=
  event_iff check_1a19c28aa345_6 e
example : tests check_1a19c28aa345_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第二十四条（节选）　历史文化名城保护规划应当达到专项规划深度。
正向行为及其限定核对
-/
def check_ddf2fb5a196c_24 : Rule :=
  ⟨"历史文化名城保护规划", .duty, none, "达到", "专项规划深度"⟩
theorem rule_ddf2fb5a196c_24 (e : Evidence) :
    review check_ddf2fb5a196c_24 e = .fulfilled ∨ review check_ddf2fb5a196c_24 e = .exercised ∨
      review check_ddf2fb5a196c_24 e = .prohibited ↔ occurred check_ddf2fb5a196c_24 e :=
  event_iff check_ddf2fb5a196c_24 e
example : tests check_ddf2fb5a196c_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第十五条（节选）　国家教育考试试卷应当使用国家规定的文字和语种。
正向行为及其限定核对
-/
def check_dcc49163d979_15 : Rule :=
  ⟨"国家教育考试试卷", .duty, none, "使用", "国家规定的文字和语种"⟩
theorem rule_dcc49163d979_15 (e : Evidence) :
    review check_dcc49163d979_15 e = .fulfilled ∨ review check_dcc49163d979_15 e = .exercised ∨
      review check_dcc49163d979_15 e = .prohibited ↔ occurred check_dcc49163d979_15 e :=
  event_iff check_dcc49163d979_15 e
example : tests check_dcc49163d979_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第四十条（节选）　申请在国有土地上建成房屋的初始登记，应当提交记载有土地使用权状况的不动产权属证书、建设工程竣工规划核实确认书和房地产调查或者测绘报告。
正向行为及其限定核对
-/
def check_093e81c0475a_40 : Rule :=
  ⟨"申请在国有土地上建成房屋的初始登记，", .duty, none, "提交", "记载有土地使用权状况的不动产权属证书、建设工程竣工规划核实确认书和房地产调查或者测绘报告"⟩
theorem rule_093e81c0475a_40 (e : Evidence) :
    review check_093e81c0475a_40 e = .fulfilled ∨ review check_093e81c0475a_40 e = .exercised ∨
      review check_093e81c0475a_40 e = .prohibited ↔ occurred check_093e81c0475a_40 e :=
  event_iff check_093e81c0475a_40 e
example : tests check_093e81c0475a_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第四十五条（节选）　申请最高额抵押权初始登记，应当提交最高额抵押合同以及一定期间内将连续发生债权的合同或者其他登记原因的证明材料。
正向行为及其限定核对
-/
def check_093e81c0475a_45 : Rule :=
  ⟨"申请最高额抵押权初始登记，", .duty, none, "提交", "最高额抵押合同以及一定期间内将连续发生债权的合同或者其他登记原因的证明材料"⟩
theorem rule_093e81c0475a_45 (e : Evidence) :
    review check_093e81c0475a_45 e = .fulfilled ∨ review check_093e81c0475a_45 e = .exercised ∨
      review check_093e81c0475a_45 e = .prohibited ↔ occurred check_093e81c0475a_45 e :=
  event_iff check_093e81c0475a_45 e
example : tests check_093e81c0475a_45 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第四条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_6e1533977beb_4 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_6e1533977beb_4 (e : Evidence) :
    review check_6e1533977beb_4 e = .fulfilled ∨ review check_6e1533977beb_4 e = .exercised ∨
      review check_6e1533977beb_4 e = .prohibited ↔ occurred check_6e1533977beb_4 e :=
  event_iff check_6e1533977beb_4 e
example : tests check_6e1533977beb_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第五条（节选）　地方立法应当体现人民意志，
正向行为及其限定核对
-/
def check_6e1533977beb_5 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民意志"⟩
theorem rule_6e1533977beb_5 (e : Evidence) :
    review check_6e1533977beb_5 e = .fulfilled ∨ review check_6e1533977beb_5 e = .exercised ∨
      review check_6e1533977beb_5 e = .prohibited ↔ occurred check_6e1533977beb_5 e :=
  event_iff check_6e1533977beb_5 e
example : tests check_6e1533977beb_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第六条（节选）　地方立法应当尊重客观规律，
正向行为及其限定核对
-/
def check_6e1533977beb_6 : Rule :=
  ⟨"地方立法", .duty, none, "尊重", "客观规律"⟩
theorem rule_6e1533977beb_6 (e : Evidence) :
    review check_6e1533977beb_6 e = .fulfilled ∨ review check_6e1533977beb_6 e = .exercised ∨
      review check_6e1533977beb_6 e = .prohibited ↔ occurred check_6e1533977beb_6 e :=
  event_iff check_6e1533977beb_6 e
example : tests check_6e1533977beb_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第八条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_6e1533977beb_8 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_6e1533977beb_8 (e : Evidence) :
    review check_6e1533977beb_8 e = .fulfilled ∨ review check_6e1533977beb_8 e = .exercised ∨
      review check_6e1533977beb_8 e = .prohibited ↔ occurred check_6e1533977beb_8 e :=
  event_iff check_6e1533977beb_8 e
example : tests check_6e1533977beb_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第五十四条（节选）　市人民代表大会常务委员会应当审查报请批准的自治条例和单行条例是否违背法律或者行政法规的基本原则，
正向行为及其限定核对
-/
def check_6e1533977beb_54 : Rule :=
  ⟨"市人民代表大会常务委员会", .duty, none, "审查", "报请批准的自治条例和单行条例是否违背法律或者行政法规的基本原则"⟩
theorem rule_6e1533977beb_54 (e : Evidence) :
    review check_6e1533977beb_54 e = .fulfilled ∨ review check_6e1533977beb_54 e = .exercised ∨
      review check_6e1533977beb_54 e = .prohibited ↔ occurred check_6e1533977beb_54 e :=
  event_iff check_6e1533977beb_54 e
example : tests check_6e1533977beb_54 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第三十四条（节选）　旧城区的整治应当优化功能布局，
正向行为及其限定核对
-/
def check_be7bfb6ca5d0_34 : Rule :=
  ⟨"旧城区的整治", .duty, none, "优化", "功能布局"⟩
theorem rule_be7bfb6ca5d0_34 (e : Evidence) :
    review check_be7bfb6ca5d0_34 e = .fulfilled ∨ review check_be7bfb6ca5d0_34 e = .exercised ∨
      review check_be7bfb6ca5d0_34 e = .prohibited ↔ occurred check_be7bfb6ca5d0_34 e :=
  event_iff check_be7bfb6ca5d0_34 e
example : tests check_be7bfb6ca5d0_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第十九条（节选）　城市供水企业的生产用电应当设置双电源或者双回路。
正向行为及其限定核对
-/
def check_53c41b5a7915_19 : Rule :=
  ⟨"城市供水企业的生产用电", .duty, none, "设置", "双电源或者双回路"⟩
theorem rule_53c41b5a7915_19 (e : Evidence) :
    review check_53c41b5a7915_19 e = .fulfilled ∨ review check_53c41b5a7915_19 e = .exercised ∨
      review check_53c41b5a7915_19 e = .prohibited ↔ occurred check_53c41b5a7915_19 e :=
  event_iff check_53c41b5a7915_19 e
example : tests check_53c41b5a7915_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第三十三条（节选）　基层法律服务所不得从事法律服务以外的经营活动。
禁止行为与对象同案核对
-/
def check_6ddbca4bca15_33 : Rule :=
  ⟨"基层法律服务所", .ban, none, "从事", "法律服务以外的经营活动"⟩
theorem rule_6ddbca4bca15_33 (e : Evidence) :
    review check_6ddbca4bca15_33 e = .fulfilled ∨ review check_6ddbca4bca15_33 e = .exercised ∨
      review check_6ddbca4bca15_33 e = .prohibited ↔ occurred check_6ddbca4bca15_33 e :=
  event_iff check_6ddbca4bca15_33 e
example : tests check_6ddbca4bca15_33 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第五十三条（节选）　进入城市建成区的货运车辆及客运车辆，应当保持车辆清洁，
正向行为及其限定核对
-/
def check_01c5111672d9_53 : Rule :=
  ⟨"进入城市建成区的货运车辆及客运车辆，", .duty, none, "保持", "车辆清洁"⟩
theorem rule_01c5111672d9_53 (e : Evidence) :
    review check_01c5111672d9_53 e = .fulfilled ∨ review check_01c5111672d9_53 e = .exercised ∨
      review check_01c5111672d9_53 e = .prohibited ↔ occurred check_01c5111672d9_53 e :=
  event_iff check_01c5111672d9_53 e
example : tests check_01c5111672d9_53 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文节选
第十三条（节选）　大足石刻保护范围和建设控制地带内，禁止建设排放二氧化硫、氮氧化物、粉尘、烟尘等大气污染物的设施，
禁止行为与对象同案核对
-/
def check_b84bd87824c1_13 : Rule :=
  ⟨"大足石刻保护范围和建设控制地带内，", .ban, none, "建设", "排放二氧化硫、氮氧化物、粉尘、烟尘等大气污染物的设施"⟩
theorem rule_b84bd87824c1_13 (e : Evidence) :
    review check_b84bd87824c1_13 e = .fulfilled ∨ review check_b84bd87824c1_13 e = .exercised ∨
      review check_b84bd87824c1_13 e = .prohibited ↔ occurred check_b84bd87824c1_13 e :=
  event_iff check_b84bd87824c1_13 e
example : tests check_b84bd87824c1_13 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第十条（节选）　列入城乡规划和天然气发展规划的天然气设施建设用地，未经法定程序不得改变土地使用性质及用途。
禁止行为与对象同案核对
-/
def check_bb459f0b56b4_10 : Rule :=
  ⟨"列入城乡规划和天然气发展规划的天然气设施建设用地，未经法定程序", .ban, none, "改变", "土地使用性质及用途"⟩
theorem rule_bb459f0b56b4_10 (e : Evidence) :
    review check_bb459f0b56b4_10 e = .fulfilled ∨ review check_bb459f0b56b4_10 e = .exercised ∨
      review check_bb459f0b56b4_10 e = .prohibited ↔ occurred check_bb459f0b56b4_10 e :=
  event_iff check_bb459f0b56b4_10 e
example : tests check_bb459f0b56b4_10 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第十三条（节选）　失业保险基金专款专用，任何单位和个人不得挪作他用，
禁止行为与对象同案核对
-/
def check_e06597f54209_13 : Rule :=
  ⟨"失业保险基金专款专用，任何单位和个人", .ban, none, "挪作", "他用"⟩
theorem rule_e06597f54209_13 (e : Evidence) :
    review check_e06597f54209_13 e = .fulfilled ∨ review check_e06597f54209_13 e = .exercised ∨
      review check_e06597f54209_13 e = .prohibited ↔ occurred check_e06597f54209_13 e :=
  event_iff check_e06597f54209_13 e
example : tests check_e06597f54209_13 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第四十八条（节选）　遗产继承时，任何人不得侵害妇女的继承权，
禁止行为与对象同案核对
-/
def check_9d665c54bbbc_48 : Rule :=
  ⟨"遗产继承时，任何人", .ban, none, "侵害", "妇女的继承权"⟩
theorem rule_9d665c54bbbc_48 (e : Evidence) :
    review check_9d665c54bbbc_48 e = .fulfilled ∨ review check_9d665c54bbbc_48 e = .exercised ∨
      review check_9d665c54bbbc_48 e = .prohibited ↔ occurred check_9d665c54bbbc_48 e :=
  event_iff check_9d665c54bbbc_48 e
example : tests check_9d665c54bbbc_48 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第四十九条（节选）　代表的活动和培训经费，应当列入本级财政预算予以保障，
正向行为及其限定核对
-/
def check_a75e051f3c19_49 : Rule :=
  ⟨"代表的活动和培训经费，", .duty, none, "列入", "本级财政预算予以保障"⟩
theorem rule_a75e051f3c19_49 (e : Evidence) :
    review check_a75e051f3c19_49 e = .fulfilled ∨ review check_a75e051f3c19_49 e = .exercised ∨
      review check_a75e051f3c19_49 e = .prohibited ↔ occurred check_a75e051f3c19_49 e :=
  event_iff check_a75e051f3c19_49 e
example : tests check_a75e051f3c19_49 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第三十三条（节选）　各政党、人民团体和代表或者选民推荐的代表候选人都应当列入代表候选人名单，
正向行为及其限定核对
-/
def check_2a1150c521ab_33 : Rule :=
  ⟨"各政党、人民团体和代表或者选民推荐的代表候选人都", .duty, none, "列入", "代表候选人名单"⟩
theorem rule_2a1150c521ab_33 (e : Evidence) :
    review check_2a1150c521ab_33 e = .fulfilled ∨ review check_2a1150c521ab_33 e = .exercised ∨
      review check_2a1150c521ab_33 e = .prohibited ↔ occurred check_2a1150c521ab_33 e :=
  event_iff check_2a1150c521ab_33 e
example : tests check_2a1150c521ab_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第二十条（节选）　对革命老区、民族地区、边远地区的农民专业合作社以及生产国家与社会急需的重要农产品的农民专业合作社，应当给予优先扶持。
正向行为及其限定核对
-/
def check_e7d876fb22de_20 : Rule :=
  ⟨"对革命老区、民族地区、边远地区的农民专业合作社以及生产国家与社会急需的重要农产品的农民专业合作社，", .duty, none, "给予", "优先扶持"⟩
theorem rule_e7d876fb22de_20 (e : Evidence) :
    review check_e7d876fb22de_20 e = .fulfilled ∨ review check_e7d876fb22de_20 e = .exercised ∨
      review check_e7d876fb22de_20 e = .prohibited ↔ occurred check_e7d876fb22de_20 e :=
  event_iff check_e7d876fb22de_20 e
example : tests check_e7d876fb22de_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第二十二条（节选）　涉农金融机构对获得示范社称号、政府奖励、参加农业保险的农民专业合作社，可以提高其信用资质评级。
可选行为及其限定核对
-/
def check_e7d876fb22de_22 : Rule :=
  ⟨"涉农金融机构对获得示范社称号、政府奖励、参加农业保险的农民专业合作社，", .option, none, "提高", "其信用资质评级"⟩
theorem rule_e7d876fb22de_22 (e : Evidence) :
    review check_e7d876fb22de_22 e = .fulfilled ∨ review check_e7d876fb22de_22 e = .exercised ∨
      review check_e7d876fb22de_22 e = .prohibited ↔ occurred check_e7d876fb22de_22 e :=
  event_iff check_e7d876fb22de_22 e
example : tests check_e7d876fb22de_22 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《重庆市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b23b2005a
原文节选
第十一条（节选）　路（街）名、桥名、居民地名的名称标志，设置在游览景区（点）、车站、机场等公共场所的标志，应当使用规范汉字。
正向行为及其限定核对
-/
def check_1bd6413f0e4d_11 : Rule :=
  ⟨"路（街）名、桥名、居民地名的名称标志，设置在游览景区（点）、车站、机场等公共场所的标志，", .duty, none, "使用", "规范汉字"⟩
theorem rule_1bd6413f0e4d_11 (e : Evidence) :
    review check_1bd6413f0e4d_11 e = .fulfilled ∨ review check_1bd6413f0e4d_11 e = .exercised ∨
      review check_1bd6413f0e4d_11 e = .prohibited ↔ occurred check_1bd6413f0e4d_11 e :=
  event_iff check_1bd6413f0e4d_11 e
example : tests check_1bd6413f0e4d_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文节选
第七条（节选）　各级人民政府及其有关部门对其工作应当给予支持帮助。
正向行为及其限定核对
-/
def check_9c2f813d52fd_7 : Rule :=
  ⟨"各级人民政府及其有关部门对其工作", .duty, none, "给予", "支持帮助"⟩
theorem rule_9c2f813d52fd_7 (e : Evidence) :
    review check_9c2f813d52fd_7 e = .fulfilled ∨ review check_9c2f813d52fd_7 e = .exercised ∨
      review check_9c2f813d52fd_7 e = .prohibited ↔ occurred check_9c2f813d52fd_7 e :=
  event_iff check_9c2f813d52fd_7 e
example : tests check_9c2f813d52fd_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第十条（节选）　国有水域、滩涂的养殖使用权，可以采取协议、招标、拍卖等方式出让。
可选行为及其限定核对
-/
def check_d8770e9b5b00_10 : Rule :=
  ⟨"国有水域、滩涂的养殖使用权，", .option, none, "采取", "协议、招标、拍卖等方式出让"⟩
theorem rule_d8770e9b5b00_10 (e : Evidence) :
    review check_d8770e9b5b00_10 e = .fulfilled ∨ review check_d8770e9b5b00_10 e = .exercised ∨
      review check_d8770e9b5b00_10 e = .prohibited ↔ occurred check_d8770e9b5b00_10 e :=
  event_iff check_d8770e9b5b00_10 e
example : tests check_d8770e9b5b00_10 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第二十八条（节选）　用于渔业兼有调蓄、灌溉、发电等功能的水体，渔业行政主管部门或者当地乡、镇人民政府应当确定渔业生产所需的最低水位线。
正向行为及其限定核对
-/
def check_d8770e9b5b00_28 : Rule :=
  ⟨"用于渔业兼有调蓄、灌溉、发电等功能的水体，渔业行政主管部门或者当地乡、镇人民政府", .duty, none, "确定", "渔业生产所需的最低水位线"⟩
theorem rule_d8770e9b5b00_28 (e : Evidence) :
    review check_d8770e9b5b00_28 e = .fulfilled ∨ review check_d8770e9b5b00_28 e = .exercised ∨
      review check_d8770e9b5b00_28 e = .prohibited ↔ occurred check_d8770e9b5b00_28 e :=
  event_iff check_d8770e9b5b00_28 e
example : tests check_d8770e9b5b00_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文节选
第十三条（节选）　市、区县（自治县）红十字会应当宣传国际人道法、红十字运动的基本原则，
正向行为及其限定核对
-/
def check_19c49ad7ff09_13 : Rule :=
  ⟨"市、区县（自治县）红十字会", .duty, none, "宣传", "国际人道法、红十字运动的基本原则"⟩
theorem rule_19c49ad7ff09_13 (e : Evidence) :
    review check_19c49ad7ff09_13 e = .fulfilled ∨ review check_19c49ad7ff09_13 e = .exercised ∨
      review check_19c49ad7ff09_13 e = .prohibited ↔ occurred check_19c49ad7ff09_13 e :=
  event_iff check_19c49ad7ff09_13 e
example : tests check_19c49ad7ff09_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第十条（节选）　审计机关履行职责所必需的经费，应当列入预算予以保证。
正向行为及其限定核对
-/
def check_81c1be8200d1_10 : Rule :=
  ⟨"审计机关履行职责所必需的经费，", .duty, none, "列入", "预算予以保证"⟩
theorem rule_81c1be8200d1_10 (e : Evidence) :
    review check_81c1be8200d1_10 e = .fulfilled ∨ review check_81c1be8200d1_10 e = .exercised ∨
      review check_81c1be8200d1_10 e = .prohibited ↔ occurred check_81c1be8200d1_10 e :=
  event_iff check_81c1be8200d1_10 e
example : tests check_81c1be8200d1_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第十七条（节选）　三峡库区、少数民族地区、资源枯竭型地区区县（自治县）人民政府应当发展符合区域开发战略、与市场需求相适应的产业，
正向行为及其限定核对
-/
def check_e3ea40d64a96_17 : Rule :=
  ⟨"三峡库区、少数民族地区、资源枯竭型地区区县（自治县）人民政府", .duty, none, "发展", "符合区域开发战略、与市场需求相适应的产业"⟩
theorem rule_e3ea40d64a96_17 (e : Evidence) :
    review check_e3ea40d64a96_17 e = .fulfilled ∨ review check_e3ea40d64a96_17 e = .exercised ∨
      review check_e3ea40d64a96_17 e = .prohibited ↔ occurred check_e3ea40d64a96_17 e :=
  event_iff check_e3ea40d64a96_17 e
example : tests check_e3ea40d64a96_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第三十条（节选）　工会工作人员不得作为用人单位代理人参加劳动争议仲裁和诉讼活动。
禁止行为与对象同案核对
-/
def check_bbaa37f8d789_30 : Rule :=
  ⟨"工会工作人员", .ban, none, "作为", "用人单位代理人参加劳动争议仲裁和诉讼活动"⟩
theorem rule_bbaa37f8d789_30 (e : Evidence) :
    review check_bbaa37f8d789_30 e = .fulfilled ∨ review check_bbaa37f8d789_30 e = .exercised ∨
      review check_bbaa37f8d789_30 e = .prohibited ↔ occurred check_bbaa37f8d789_30 e :=
  event_iff check_bbaa37f8d789_30 e
example : tests check_bbaa37f8d789_30 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第二十二条（节选）　临街建筑物外观应当保持整洁、完好，
正向行为及其限定核对
-/
def check_2d3be3925d68_22 : Rule :=
  ⟨"临街建筑物外观", .duty, none, "保持", "整洁、完好"⟩
theorem rule_2d3be3925d68_22 (e : Evidence) :
    review check_2d3be3925d68_22 e = .fulfilled ∨ review check_2d3be3925d68_22 e = .exercised ∨
      review check_2d3be3925d68_22 e = .prohibited ↔ occurred check_2d3be3925d68_22 e :=
  event_iff check_2d3be3925d68_22 e
example : tests check_2d3be3925d68_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第十三条（节选）　市政设施维护管理单位应当具备相应的资质及专业技术人员，
正向行为及其限定核对
-/
def check_c13323a40263_13 : Rule :=
  ⟨"市政设施维护管理单位", .duty, none, "具备", "相应的资质及专业技术人员"⟩
theorem rule_c13323a40263_13 (e : Evidence) :
    review check_c13323a40263_13 e = .fulfilled ∨ review check_c13323a40263_13 e = .exercised ∨
      review check_c13323a40263_13 e = .prohibited ↔ occurred check_c13323a40263_13 e :=
  event_iff check_c13323a40263_13 e
example : tests check_c13323a40263_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第三条（节选）　平安建设工作应当贯彻习近平法治思想和总体国家安全观，
正向行为及其限定核对
-/
def check_0efdf1de99bd_3 : Rule :=
  ⟨"平安建设工作", .duty, none, "贯彻", "习近平法治思想和总体国家安全观"⟩
theorem rule_0efdf1de99bd_3 (e : Evidence) :
    review check_0efdf1de99bd_3 e = .fulfilled ∨ review check_0efdf1de99bd_3 e = .exercised ∨
      review check_0efdf1de99bd_3 e = .prohibited ↔ occurred check_0efdf1de99bd_3 e :=
  event_iff check_0efdf1de99bd_3 e
example : tests check_0efdf1de99bd_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第二十三条（节选）　户外广告应当使用规范的语言文字，
正向行为及其限定核对
-/
def check_48c03fe9e630_23 : Rule :=
  ⟨"户外广告", .duty, none, "使用", "规范的语言文字"⟩
theorem rule_48c03fe9e630_23 (e : Evidence) :
    review check_48c03fe9e630_23 e = .fulfilled ∨ review check_48c03fe9e630_23 e = .exercised ∨
      review check_48c03fe9e630_23 e = .prohibited ↔ occurred check_48c03fe9e630_23 e :=
  event_iff check_48c03fe9e630_23 e
example : tests check_48c03fe9e630_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第二十六条（节选）　代理他人发布户外广告，应当具有代理发布户外广告的经营资格。
正向行为及其限定核对
-/
def check_48c03fe9e630_26 : Rule :=
  ⟨"代理他人发布户外广告，", .duty, none, "具有", "代理发布户外广告的经营资格"⟩
theorem rule_48c03fe9e630_26 (e : Evidence) :
    review check_48c03fe9e630_26 e = .fulfilled ∨ review check_48c03fe9e630_26 e = .exercised ∨
      review check_48c03fe9e630_26 e = .prohibited ↔ occurred check_48c03fe9e630_26 e :=
  event_iff check_48c03fe9e630_26 e
example : tests check_48c03fe9e630_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第二十七条（节选）　公益广告设置人和管理人不得改变公益广告设施的使用性质发布商业广告，
禁止行为与对象同案核对
-/
def check_48c03fe9e630_27 : Rule :=
  ⟨"公益广告设置人和管理人", .ban, none, "改变", "公益广告设施的使用性质发布商业广告"⟩
theorem rule_48c03fe9e630_27 (e : Evidence) :
    review check_48c03fe9e630_27 e = .fulfilled ∨ review check_48c03fe9e630_27 e = .exercised ∨
      review check_48c03fe9e630_27 e = .prohibited ↔ occurred check_48c03fe9e630_27 e :=
  event_iff check_48c03fe9e630_27 e
example : tests check_48c03fe9e630_27 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第二十条（节选）　从事技术贸易的经纪人应当具备专业知识，
正向行为及其限定核对
-/
def check_a3e27370ee86_20 : Rule :=
  ⟨"从事技术贸易的经纪人", .duty, none, "具备", "专业知识"⟩
theorem rule_a3e27370ee86_20 (e : Evidence) :
    review check_a3e27370ee86_20 e = .fulfilled ∨ review check_a3e27370ee86_20 e = .exercised ∨
      review check_a3e27370ee86_20 e = .prohibited ↔ occurred check_a3e27370ee86_20 e :=
  event_iff check_a3e27370ee86_20 e
example : tests check_a3e27370ee86_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第三条（节选）　任何组织和个人不得侵害少数民族公民的合法权益，
禁止行为与对象同案核对
-/
def check_e64bb3ae9cd4_3 : Rule :=
  ⟨"任何组织和个人", .ban, none, "侵害", "少数民族公民的合法权益"⟩
theorem rule_e64bb3ae9cd4_3 (e : Evidence) :
    review check_e64bb3ae9cd4_3 e = .fulfilled ∨ review check_e64bb3ae9cd4_3 e = .exercised ∨
      review check_e64bb3ae9cd4_3 e = .prohibited ↔ occurred check_e64bb3ae9cd4_3 e :=
  event_iff check_e64bb3ae9cd4_3 e
example : tests check_e64bb3ae9cd4_3 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第十四条（节选）　市和区县（自治县）人民政府及有关部门应当帮助民族乡和少数民族人口较多的贫困乡（镇）、村加强农业、林业、水利、电力、通讯、交通等基础设施建设。
正向行为及其限定核对
-/
def check_e64bb3ae9cd4_14 : Rule :=
  ⟨"市和区县（自治县）人民政府及有关部门", .duty, none, "帮助", "民族乡和少数民族人口较多的贫困乡（镇）、村加强农业、林业、水利、电力、通讯、交通等基础设施建设"⟩
theorem rule_e64bb3ae9cd4_14 (e : Evidence) :
    review check_e64bb3ae9cd4_14 e = .fulfilled ∨ review check_e64bb3ae9cd4_14 e = .exercised ∨
      review check_e64bb3ae9cd4_14 e = .prohibited ↔ occurred check_e64bb3ae9cd4_14 e :=
  event_iff check_e64bb3ae9cd4_14 e
example : tests check_e64bb3ae9cd4_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第三十二条（节选）　报刊、广播电视、网络等媒体应当宣传文明行为规范和先进事迹，
正向行为及其限定核对
-/
def check_5d1e7e210deb_32 : Rule :=
  ⟨"报刊、广播电视、网络等媒体", .duty, none, "宣传", "文明行为规范和先进事迹"⟩
theorem rule_5d1e7e210deb_32 (e : Evidence) :
    review check_5d1e7e210deb_32 e = .fulfilled ∨ review check_5d1e7e210deb_32 e = .exercised ∨
      review check_5d1e7e210deb_32 e = .prohibited ↔ occurred check_5d1e7e210deb_32 e :=
  event_iff check_5d1e7e210deb_32 e
example : tests check_5d1e7e210deb_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第八条（节选）　父母或者其他监护人应当依法履行对未成年人的抚养义务和监护职责，
正向行为及其限定核对
-/
def check_3319b6f498f7_8 : Rule :=
  ⟨"父母或者其他监护人", .duty, (some "依法"), "履行", "对未成年人的抚养义务和监护职责"⟩
theorem rule_3319b6f498f7_8 (e : Evidence) :
    review check_3319b6f498f7_8 e = .fulfilled ∨ review check_3319b6f498f7_8 e = .exercised ∨
      review check_3319b6f498f7_8 e = .prohibited ↔ occurred check_3319b6f498f7_8 e :=
  event_iff check_3319b6f498f7_8 e
example : tests check_3319b6f498f7_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第十七条（节选）　对侵害未成年人合法权益的行为，父母及其他监护人应当予以制止并及时向有关部门报告。
正向行为及其限定核对
-/
def check_3319b6f498f7_17 : Rule :=
  ⟨"对侵害未成年人合法权益的行为，父母及其他监护人", .duty, none, "予以", "制止并及时向有关部门报告"⟩
theorem rule_3319b6f498f7_17 (e : Evidence) :
    review check_3319b6f498f7_17 e = .fulfilled ∨ review check_3319b6f498f7_17 e = .exercised ∨
      review check_3319b6f498f7_17 e = .prohibited ↔ occurred check_3319b6f498f7_17 e :=
  event_iff check_3319b6f498f7_17 e
example : tests check_3319b6f498f7_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第二十四条（节选）　学校的教职员工应当尊重未成年学生的人格，
正向行为及其限定核对
-/
def check_3319b6f498f7_24 : Rule :=
  ⟨"学校的教职员工", .duty, none, "尊重", "未成年学生的人格"⟩
theorem rule_3319b6f498f7_24 (e : Evidence) :
    review check_3319b6f498f7_24 e = .fulfilled ∨ review check_3319b6f498f7_24 e = .exercised ∨
      review check_3319b6f498f7_24 e = .prohibited ↔ occurred check_3319b6f498f7_24 e :=
  event_iff check_3319b6f498f7_24 e
example : tests check_3319b6f498f7_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第十六条（节选）　规模化供水覆盖区域内，能够满足用水需求的，禁止新建经营性供水工程，
禁止行为与对象同案核对
-/
def check_c4c5ea623b58_16 : Rule :=
  ⟨"规模化供水覆盖区域内，能够满足用水需求的，", .ban, none, "新建", "经营性供水工程"⟩
theorem rule_c4c5ea623b58_16 (e : Evidence) :
    review check_c4c5ea623b58_16 e = .fulfilled ∨ review check_c4c5ea623b58_16 e = .exercised ∨
      review check_c4c5ea623b58_16 e = .prohibited ↔ occurred check_c4c5ea623b58_16 e :=
  event_iff check_c4c5ea623b58_16 e
example : tests check_c4c5ea623b58_16 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第十八条（节选）　规模化供水工程应当进行产权登记。
正向行为及其限定核对
-/
def check_c4c5ea623b58_18 : Rule :=
  ⟨"规模化供水工程", .duty, none, "进行", "产权登记"⟩
theorem rule_c4c5ea623b58_18 (e : Evidence) :
    review check_c4c5ea623b58_18 e = .fulfilled ∨ review check_c4c5ea623b58_18 e = .exercised ∨
      review check_c4c5ea623b58_18 e = .prohibited ↔ occurred check_c4c5ea623b58_18 e :=
  event_iff check_c4c5ea623b58_18 e
example : tests check_c4c5ea623b58_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第三十条（节选）　市、区县（自治县）人民政府及生态环境等有关部门应当依法划定村镇供水水源保护区或者保护范围，
正向行为及其限定核对
-/
def check_c4c5ea623b58_30 : Rule :=
  ⟨"市、区县（自治县）人民政府及生态环境等有关部门", .duty, (some "依法"), "划定", "村镇供水水源保护区或者保护范围"⟩
theorem rule_c4c5ea623b58_30 (e : Evidence) :
    review check_c4c5ea623b58_30 e = .fulfilled ∨ review check_c4c5ea623b58_30 e = .exercised ∨
      review check_c4c5ea623b58_30 e = .prohibited ↔ occurred check_c4c5ea623b58_30 e :=
  event_iff check_c4c5ea623b58_30 e
example : tests check_c4c5ea623b58_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第四十四条（节选）　名镇名村的产业发展，不得影响名镇名村的保护，
禁止行为与对象同案核对
-/
def check_1130839cb8ba_44 : Rule :=
  ⟨"名镇名村的产业发展，", .ban, none, "影响", "名镇名村的保护"⟩
theorem rule_1130839cb8ba_44 (e : Evidence) :
    review check_1130839cb8ba_44 e = .fulfilled ∨ review check_1130839cb8ba_44 e = .exercised ∨
      review check_1130839cb8ba_44 e = .prohibited ↔ occurred check_1130839cb8ba_44 e :=
  event_iff check_1130839cb8ba_44 e
example : tests check_1130839cb8ba_44 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《重庆市林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae
原文节选
第十四条（节选）　在林地争议解决之前，任何一方不得采伐有争议的林木，
禁止行为与对象同案核对
-/
def check_2e959ad86fb5_14 : Rule :=
  ⟨"在林地争议解决之前，任何一方", .ban, none, "采伐", "有争议的林木"⟩
theorem rule_2e959ad86fb5_14 (e : Evidence) :
    review check_2e959ad86fb5_14 e = .fulfilled ∨ review check_2e959ad86fb5_14 e = .exercised ∨
      review check_2e959ad86fb5_14 e = .prohibited ↔ occurred check_2e959ad86fb5_14 e :=
  event_iff check_2e959ad86fb5_14 e
example : tests check_2e959ad86fb5_14 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第十七条（节选）　特殊教育机构和普通学校附设的特殊教育点，应当具备适合残疾人学习、康复和生活特点的场所和设施。
正向行为及其限定核对
-/
def check_f2bf49c1e2d0_17 : Rule :=
  ⟨"特殊教育机构和普通学校附设的特殊教育点，", .duty, none, "具备", "适合残疾人学习、康复和生活特点的场所和设施"⟩
theorem rule_f2bf49c1e2d0_17 (e : Evidence) :
    review check_f2bf49c1e2d0_17 e = .fulfilled ∨ review check_f2bf49c1e2d0_17 e = .exercised ∨
      review check_f2bf49c1e2d0_17 e = .prohibited ↔ occurred check_f2bf49c1e2d0_17 e :=
  event_iff check_f2bf49c1e2d0_17 e
example : tests check_f2bf49c1e2d0_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第二十八条（节选）　有条件的场所应当配备一定数量的轮椅供残疾人免费使用。
正向行为及其限定核对
-/
def check_f2bf49c1e2d0_28 : Rule :=
  ⟨"有条件的场所", .duty, none, "配备", "一定数量的轮椅供残疾人免费使用"⟩
theorem rule_f2bf49c1e2d0_28 (e : Evidence) :
    review check_f2bf49c1e2d0_28 e = .fulfilled ∨ review check_f2bf49c1e2d0_28 e = .exercised ∨
      review check_f2bf49c1e2d0_28 e = .prohibited ↔ occurred check_f2bf49c1e2d0_28 e :=
  event_iff check_f2bf49c1e2d0_28 e
example : tests check_f2bf49c1e2d0_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第十二条（节选）　运输机场应当建设完善旅客服务、航空货运集散、公共交通、油料供应以及航空器维修保障等配套基础设施。
正向行为及其限定核对
-/
def check_aeaff8dfa986_12 : Rule :=
  ⟨"运输机场", .duty, none, "建设", "完善旅客服务、航空货运集散、公共交通、油料供应以及航空器维修保障等配套基础设施"⟩
theorem rule_aeaff8dfa986_12 (e : Evidence) :
    review check_aeaff8dfa986_12 e = .fulfilled ∨ review check_aeaff8dfa986_12 e = .exercised ∨
      review check_aeaff8dfa986_12 e = .prohibited ↔ occurred check_aeaff8dfa986_12 e :=
  event_iff check_aeaff8dfa986_12 e
example : tests check_aeaff8dfa986_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第二十条（节选）　市、区县（自治县）人民政府及其有关部门应当支持大型企业与产业链上下游中小民营经济组织建立合作机制，
正向行为及其限定核对
-/
def check_b9136bcbbbc2_20 : Rule :=
  ⟨"市、区县（自治县）人民政府及其有关部门", .duty, none, "支持", "大型企业与产业链上下游中小民营经济组织建立合作机制"⟩
theorem rule_b9136bcbbbc2_20 (e : Evidence) :
    review check_b9136bcbbbc2_20 e = .fulfilled ∨ review check_b9136bcbbbc2_20 e = .exercised ∨
      review check_b9136bcbbbc2_20 e = .prohibited ↔ occurred check_b9136bcbbbc2_20 e :=
  event_iff check_b9136bcbbbc2_20 e
example : tests check_b9136bcbbbc2_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第十二条（节选）　国家重要水文测站和市级水文测站建设应当纳入市级基本建设计划，
正向行为及其限定核对
-/
def check_0a720ed8e961_12 : Rule :=
  ⟨"国家重要水文测站和市级水文测站建设", .duty, none, "纳入", "市级基本建设计划"⟩
theorem rule_0a720ed8e961_12 (e : Evidence) :
    review check_0a720ed8e961_12 e = .fulfilled ∨ review check_0a720ed8e961_12 e = .exercised ∨
      review check_0a720ed8e961_12 e = .prohibited ↔ occurred check_0a720ed8e961_12 e :=
  event_iff check_0a720ed8e961_12 e
example : tests check_0a720ed8e961_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第十条（节选）　建设水力发电站，应当保护生态环境和文物，
正向行为及其限定核对
-/
def check_53a67d8c3adb_10 : Rule :=
  ⟨"建设水力发电站，", .duty, none, "保护", "生态环境和文物"⟩
theorem rule_53a67d8c3adb_10 (e : Evidence) :
    review check_53a67d8c3adb_10 e = .fulfilled ∨ review check_53a67d8c3adb_10 e = .exercised ∨
      review check_53a67d8c3adb_10 e = .prohibited ↔ occurred check_53a67d8c3adb_10 e :=
  event_iff check_53a67d8c3adb_10 e
example : tests check_53a67d8c3adb_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第二十四条（节选）　被检查单位和个人应当积极配合水行政主管部门及其直属水资源管理、监测机构的监督检查，
正向行为及其限定核对
-/
def check_53a67d8c3adb_24 : Rule :=
  ⟨"被检查单位和个人", .duty, (some "积极"), "配合", "水行政主管部门及其直属水资源管理、监测机构的监督检查"⟩
theorem rule_53a67d8c3adb_24 (e : Evidence) :
    review check_53a67d8c3adb_24 e = .fulfilled ∨ review check_53a67d8c3adb_24 e = .exercised ∨
      review check_53a67d8c3adb_24 e = .prohibited ↔ occurred check_53a67d8c3adb_24 e :=
  event_iff check_53a67d8c3adb_24 e
example : tests check_53a67d8c3adb_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第二十六条（节选）　取水单位或者个人、水工程管理单位应当服从市、区县（自治县）水行政主管部门对水资源的统一调度。
正向行为及其限定核对
-/
def check_53a67d8c3adb_26 : Rule :=
  ⟨"取水单位或者个人、水工程管理单位", .duty, none, "服从", "市、区县（自治县）水行政主管部门对水资源的统一调度"⟩
theorem rule_53a67d8c3adb_26 (e : Evidence) :
    review check_53a67d8c3adb_26 e = .fulfilled ∨ review check_53a67d8c3adb_26 e = .exercised ∨
      review check_53a67d8c3adb_26 e = .prohibited ↔ occurred check_53a67d8c3adb_26 e :=
  event_iff check_53a67d8c3adb_26 e
example : tests check_53a67d8c3adb_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第二十九条（节选）　取水单位和个人不得随意改变取水许可规定条件。
禁止行为明示修饰语核对
-/
def check_53a67d8c3adb_29 : Rule :=
  ⟨"取水单位和个人", .ban, (some "随意"), "改变", "取水许可规定条件"⟩
theorem rule_53a67d8c3adb_29 (e : Evidence) :
    review check_53a67d8c3adb_29 e = .fulfilled ∨ review check_53a67d8c3adb_29 e = .exercised ∨
      review check_53a67d8c3adb_29 e = .prohibited ↔ occurred check_53a67d8c3adb_29 e :=
  event_iff check_53a67d8c3adb_29 e
example : tests check_53a67d8c3adb_29 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第二十八条（节选）　从事测绘地理信息活动的单位，应当使用经计量检定合格且在有效期内的测绘仪器和设备。
正向行为及其限定核对
-/
def check_df27ece25c7e_28 : Rule :=
  ⟨"从事测绘地理信息活动的单位，", .duty, none, "使用", "经计量检定合格且在有效期内的测绘仪器和设备"⟩
theorem rule_df27ece25c7e_28 (e : Evidence) :
    review check_df27ece25c7e_28 e = .fulfilled ∨ review check_df27ece25c7e_28 e = .exercised ∨
      review check_df27ece25c7e_28 e = .prohibited ↔ occurred check_df27ece25c7e_28 e :=
  event_iff check_df27ece25c7e_28 e
example : tests check_df27ece25c7e_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第十三条（节选）　经营者不得违背消费者意愿强行销售商品或者提供服务，
禁止行为与对象同案核对
-/
def check_04601ef9c3f2_13 : Rule :=
  ⟨"经营者", .ban, none, "违背", "消费者意愿强行销售商品或者提供服务"⟩
theorem rule_04601ef9c3f2_13 (e : Evidence) :
    review check_04601ef9c3f2_13 e = .fulfilled ∨ review check_04601ef9c3f2_13 e = .exercised ∨
      review check_04601ef9c3f2_13 e = .prohibited ↔ occurred check_04601ef9c3f2_13 e :=
  event_iff check_04601ef9c3f2_13 e
example : tests check_04601ef9c3f2_13 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文节选
第三十三条（节选）　价格认定机构办理价格认定事项不得收取任何费用。
禁止行为与对象同案核对
-/
def check_8bf2674a0b5d_33 : Rule :=
  ⟨"价格认定机构办理价格认定事项", .ban, none, "收取", "任何费用"⟩
theorem rule_8bf2674a0b5d_33 (e : Evidence) :
    review check_8bf2674a0b5d_33 e = .fulfilled ∨ review check_8bf2674a0b5d_33 e = .exercised ∨
      review check_8bf2674a0b5d_33 e = .prohibited ↔ occurred check_8bf2674a0b5d_33 e :=
  event_iff check_8bf2674a0b5d_33 e
example : tests check_8bf2674a0b5d_33 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第六十八条（节选）　街道办事处、乡（镇）人民政府和住房城乡建设主管部门应当加强对物业服务企业交接工作的监督管理。
正向行为及其限定核对
-/
def check_53b44a05d5c7_68 : Rule :=
  ⟨"街道办事处、乡（镇）人民政府和住房城乡建设主管部门", .duty, none, "加强", "对物业服务企业交接工作的监督管理"⟩
theorem rule_53b44a05d5c7_68 (e : Evidence) :
    review check_53b44a05d5c7_68 e = .fulfilled ∨ review check_53b44a05d5c7_68 e = .exercised ∨
      review check_53b44a05d5c7_68 e = .prohibited ↔ occurred check_53b44a05d5c7_68 e :=
  event_iff check_53b44a05d5c7_68 e
example : tests check_53b44a05d5c7_68 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第二十六条（节选）　锅炉制造单位生产的锅炉应当符合节能环保要求，
正向行为及其限定核对
-/
def check_27101f8a98b3_26 : Rule :=
  ⟨"锅炉制造单位生产的锅炉", .duty, none, "符合", "节能环保要求"⟩
theorem rule_27101f8a98b3_26 (e : Evidence) :
    review check_27101f8a98b3_26 e = .fulfilled ∨ review check_27101f8a98b3_26 e = .exercised ∨
      review check_27101f8a98b3_26 e = .prohibited ↔ occurred check_27101f8a98b3_26 e :=
  event_iff check_27101f8a98b3_26 e
example : tests check_27101f8a98b3_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文节选
第三十一条（节选）　献血工作情况应当纳入各地、各部门卫生城市（区）、文明城市（区）、文明单位创建考核评价体系。
正向行为及其限定核对
-/
def check_fb96d22bf72a_31 : Rule :=
  ⟨"献血工作情况", .duty, none, "纳入", "各地、各部门卫生城市（区）、文明城市（区）、文明单位创建考核评价体系"⟩
theorem rule_fb96d22bf72a_31 (e : Evidence) :
    review check_fb96d22bf72a_31 e = .fulfilled ∨ review check_fb96d22bf72a_31 e = .exercised ∨
      review check_fb96d22bf72a_31 e = .prohibited ↔ occurred check_fb96d22bf72a_31 e :=
  event_iff check_fb96d22bf72a_31 e
example : tests check_fb96d22bf72a_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第三十五条（节选）　废旧家具等体积大、整体性强的大件垃圾应当进行定点回收或者拆解分类利用和无害化处理。
正向行为及其限定核对
-/
def check_087a2ec4ec71_35 : Rule :=
  ⟨"废旧家具等体积大、整体性强的大件垃圾", .duty, none, "进行", "定点回收或者拆解分类利用和无害化处理"⟩
theorem rule_087a2ec4ec71_35 (e : Evidence) :
    review check_087a2ec4ec71_35 e = .fulfilled ∨ review check_087a2ec4ec71_35 e = .exercised ∨
      review check_087a2ec4ec71_35 e = .prohibited ↔ occurred check_087a2ec4ec71_35 e :=
  event_iff check_087a2ec4ec71_35 e
example : tests check_087a2ec4ec71_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文节选
第六条（节选）　基础电信建设项目应当纳入本市各级人民政府城市建设总体规划和村镇、集镇建设总体规划。
正向行为及其限定核对
-/
def check_e02e0e62e5fa_6 : Rule :=
  ⟨"基础电信建设项目", .duty, none, "纳入", "本市各级人民政府城市建设总体规划和村镇、集镇建设总体规划"⟩
theorem rule_e02e0e62e5fa_6 (e : Evidence) :
    review check_e02e0e62e5fa_6 e = .fulfilled ∨ review check_e02e0e62e5fa_6 e = .exercised ∨
      review check_e02e0e62e5fa_6 e = .prohibited ↔ occurred check_e02e0e62e5fa_6 e :=
  event_iff check_e02e0e62e5fa_6 e
example : tests check_e02e0e62e5fa_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文节选
第七条（节选）　规划或者建设道路、桥梁、隧道、地下铁道等工程，应当事先通知市电信主管部门和电信业务经营者，
正向行为及其限定核对
-/
def check_e02e0e62e5fa_7 : Rule :=
  ⟨"规划或者建设道路、桥梁、隧道、地下铁道等工程，", .duty, (some "事先"), "通知", "市电信主管部门和电信业务经营者"⟩
theorem rule_e02e0e62e5fa_7 (e : Evidence) :
    review check_e02e0e62e5fa_7 e = .fulfilled ∨ review check_e02e0e62e5fa_7 e = .exercised ∨
      review check_e02e0e62e5fa_7 e = .prohibited ↔ occurred check_e02e0e62e5fa_7 e :=
  event_iff check_e02e0e62e5fa_7 e
example : tests check_e02e0e62e5fa_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第三十条（节选）　开采矿产资源应当采用符合国家标准的采矿方法和选矿工艺，
正向行为及其限定核对
-/
def check_6a8481b08d26_30 : Rule :=
  ⟨"开采矿产资源", .duty, none, "采用", "符合国家标准的采矿方法和选矿工艺"⟩
theorem rule_6a8481b08d26_30 (e : Evidence) :
    review check_6a8481b08d26_30 e = .fulfilled ∨ review check_6a8481b08d26_30 e = .exercised ∨
      review check_6a8481b08d26_30 e = .prohibited ↔ occurred check_6a8481b08d26_30 e :=
  event_iff check_6a8481b08d26_30 e
example : tests check_6a8481b08d26_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第三十五条（节选）　探矿权或者采矿权转让，受让人应当具备探矿权申请人或者采矿权申请人的条件。
正向行为及其限定核对
-/
def check_6a8481b08d26_35 : Rule :=
  ⟨"探矿权或者采矿权转让，受让人", .duty, none, "具备", "探矿权申请人或者采矿权申请人的条件"⟩
theorem rule_6a8481b08d26_35 (e : Evidence) :
    review check_6a8481b08d26_35 e = .fulfilled ∨ review check_6a8481b08d26_35 e = .exercised ∨
      review check_6a8481b08d26_35 e = .prohibited ↔ occurred check_6a8481b08d26_35 e :=
  event_iff check_6a8481b08d26_35 e
example : tests check_6a8481b08d26_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第十一条（节选）　邮政、电信、电视网络、铁路、供电、供水、供气、路桥等公用企业或者依法具有独占地位的经营者不得擅自提高商品或者服务的价格，
禁止行为明示修饰语核对
-/
def check_e2af3ded93f5_11 : Rule :=
  ⟨"邮政、电信、电视网络、铁路、供电、供水、供气、路桥等公用企业或者依法具有独占地位的经营者", .ban, (some "擅自"), "提高", "商品或者服务的价格"⟩
theorem rule_e2af3ded93f5_11 (e : Evidence) :
    review check_e2af3ded93f5_11 e = .fulfilled ∨ review check_e2af3ded93f5_11 e = .exercised ∨
      review check_e2af3ded93f5_11 e = .prohibited ↔ occurred check_e2af3ded93f5_11 e :=
  event_iff check_e2af3ded93f5_11 e
example : tests check_e2af3ded93f5_11 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第二十一条（节选）　大型洽谈会、博览会等大型活动的承办单位，应当利用场馆和设施开展相关的科普宣传。
正向行为及其限定核对
-/
def check_2d5068a3b091_21 : Rule :=
  ⟨"大型洽谈会、博览会等大型活动的承办单位，", .duty, none, "利用", "场馆和设施开展相关的科普宣传"⟩
theorem rule_2d5068a3b091_21 (e : Evidence) :
    review check_2d5068a3b091_21 e = .fulfilled ∨ review check_2d5068a3b091_21 e = .exercised ∨
      review check_2d5068a3b091_21 e = .prohibited ↔ occurred check_2d5068a3b091_21 e :=
  event_iff check_2d5068a3b091_21 e
example : tests check_2d5068a3b091_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第二十八条（节选）　重点科普性文艺作品创作应当纳入创作生产文艺精品专项资金资助范围。
正向行为及其限定核对
-/
def check_2d5068a3b091_28 : Rule :=
  ⟨"重点科普性文艺作品创作", .duty, none, "纳入", "创作生产文艺精品专项资金资助范围"⟩
theorem rule_2d5068a3b091_28 (e : Evidence) :
    review check_2d5068a3b091_28 e = .fulfilled ∨ review check_2d5068a3b091_28 e = .exercised ∨
      review check_2d5068a3b091_28 e = .prohibited ↔ occurred check_2d5068a3b091_28 e :=
  event_iff check_2d5068a3b091_28 e
example : tests check_2d5068a3b091_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第九条（节选）　统计调查对象的统计违法信息应当纳入相关信用诚信系统，
正向行为及其限定核对
-/
def check_842985b7e795_9 : Rule :=
  ⟨"统计调查对象的统计违法信息", .duty, none, "纳入", "相关信用诚信系统"⟩
theorem rule_842985b7e795_9 (e : Evidence) :
    review check_842985b7e795_9 e = .fulfilled ∨ review check_842985b7e795_9 e = .exercised ∨
      review check_842985b7e795_9 e = .prohibited ↔ occurred check_842985b7e795_9 e :=
  event_iff check_842985b7e795_9 e
example : tests check_842985b7e795_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第十四条（节选）　赡养人的配偶应当协助赡养人履行赡养义务。
正向行为及其限定核对
-/
def check_829fc067c267_14 : Rule :=
  ⟨"赡养人的配偶", .duty, none, "协助", "赡养人履行赡养义务"⟩
theorem rule_829fc067c267_14 (e : Evidence) :
    review check_829fc067c267_14 e = .fulfilled ∨ review check_829fc067c267_14 e = .exercised ∨
      review check_829fc067c267_14 e = .prohibited ↔ occurred check_829fc067c267_14 e :=
  event_iff check_829fc067c267_14 e
example : tests check_829fc067c267_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第二十三条（节选）　区县（自治县）人民政府及其有关部门、乡镇人民政府、街道办事处等应当做好转移过程中的安全保障工作，
正向行为及其限定核对
-/
def check_7204e72cd1df_23 : Rule :=
  ⟨"区县（自治县）人民政府及其有关部门、乡镇人民政府、街道办事处等", .duty, none, "做好", "转移过程中的安全保障工作"⟩
theorem rule_7204e72cd1df_23 (e : Evidence) :
    review check_7204e72cd1df_23 e = .fulfilled ∨ review check_7204e72cd1df_23 e = .exercised ∨
      review check_7204e72cd1df_23 e = .prohibited ↔ occurred check_7204e72cd1df_23 e :=
  event_iff check_7204e72cd1df_23 e
example : tests check_7204e72cd1df_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第十三条（节选）　区县（自治县）人民政府应当做好航道工程建设项目用地征收补偿等相关工作。
正向行为及其限定核对
-/
def check_01b1d183b832_13 : Rule :=
  ⟨"区县（自治县）人民政府", .duty, none, "做好", "航道工程建设项目用地征收补偿等相关工作"⟩
theorem rule_01b1d183b832_13 (e : Evidence) :
    review check_01b1d183b832_13 e = .fulfilled ∨ review check_01b1d183b832_13 e = .exercised ∨
      review check_01b1d183b832_13 e = .prohibited ↔ occurred check_01b1d183b832_13 e :=
  event_iff check_01b1d183b832_13 e
example : tests check_01b1d183b832_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第六条（节选）　在蚕种科研、推广、生产和管理等工作中成绩显著的单位或个人，市、区县（自治县）人民政府或蚕种行政主管部门应当给予表彰奖励。
正向行为及其限定核对
-/
def check_bc4b0a915e8e_6 : Rule :=
  ⟨"在蚕种科研、推广、生产和管理等工作中成绩显著的单位或个人，市、区县（自治县）人民政府或蚕种行政主管部门", .duty, none, "给予", "表彰奖励"⟩
theorem rule_bc4b0a915e8e_6 (e : Evidence) :
    review check_bc4b0a915e8e_6 e = .fulfilled ∨ review check_bc4b0a915e8e_6 e = .exercised ∨
      review check_bc4b0a915e8e_6 e = .prohibited ↔ occurred check_bc4b0a915e8e_6 e :=
  event_iff check_bc4b0a915e8e_6 e
example : tests check_bc4b0a915e8e_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第二十五条（节选）　从事蚕种供应的单位必须取得《蚕种供应许可证》。
正向行为及其限定核对
-/
def check_bc4b0a915e8e_25 : Rule :=
  ⟨"从事蚕种供应的单位", .duty, none, "取得", "《蚕种供应许可证》"⟩
theorem rule_bc4b0a915e8e_25 (e : Evidence) :
    review check_bc4b0a915e8e_25 e = .fulfilled ∨ review check_bc4b0a915e8e_25 e = .exercised ∨
      review check_bc4b0a915e8e_25 e = .prohibited ↔ occurred check_bc4b0a915e8e_25 e :=
  event_iff check_bc4b0a915e8e_25 e
example : tests check_bc4b0a915e8e_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第二十四条（节选）　行政事业性收费必须使用国务院财政部门或市财政部门统一印制的行政事业性收费票据。
正向行为及其限定核对
-/
def check_c7cd60342733_24 : Rule :=
  ⟨"行政事业性收费", .duty, none, "使用", "国务院财政部门或市财政部门统一印制的行政事业性收费票据"⟩
theorem rule_c7cd60342733_24 (e : Evidence) :
    review check_c7cd60342733_24 e = .fulfilled ∨ review check_c7cd60342733_24 e = .exercised ∨
      review check_c7cd60342733_24 e = .prohibited ↔ occurred check_c7cd60342733_24 e :=
  event_iff check_c7cd60342733_24 e
example : tests check_c7cd60342733_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b527f1aa8
原文节选
第十九条（节选）　受委托的组织必须具备法定条件。
正向行为及其限定核对
-/
def check_a1cf67ed8b99_19 : Rule :=
  ⟨"受委托的组织", .duty, none, "具备", "法定条件"⟩
theorem rule_a1cf67ed8b99_19 (e : Evidence) :
    review check_a1cf67ed8b99_19 e = .fulfilled ∨ review check_a1cf67ed8b99_19 e = .exercised ∨
      review check_a1cf67ed8b99_19 e = .prohibited ↔ occurred check_a1cf67ed8b99_19 e :=
  event_iff check_a1cf67ed8b99_19 e
example : tests check_a1cf67ed8b99_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文节选
第十一条（节选）　规范性文件的内容应当符合党中央的重大决策部署和国家重大改革方向，
正向行为及其限定核对
-/
def check_4b078fa4f571_11 : Rule :=
  ⟨"规范性文件的内容", .duty, none, "符合", "党中央的重大决策部署和国家重大改革方向"⟩
theorem rule_4b078fa4f571_11 (e : Evidence) :
    review check_4b078fa4f571_11 e = .fulfilled ∨ review check_4b078fa4f571_11 e = .exercised ∨
      review check_4b078fa4f571_11 e = .prohibited ↔ occurred check_4b078fa4f571_11 e :=
  event_iff check_4b078fa4f571_11 e
example : tests check_4b078fa4f571_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文节选
第四十条（节选）　规范性文件的标题可以使用决议、决定、通告、意见、通知、办法、细则或者指引等名称，
可选行为及其限定核对
-/
def check_4b078fa4f571_40 : Rule :=
  ⟨"规范性文件的标题", .option, none, "使用", "决议、决定、通告、意见、通知、办法、细则或者指引等名称"⟩
theorem rule_4b078fa4f571_40 (e : Evidence) :
    review check_4b078fa4f571_40 e = .fulfilled ∨ review check_4b078fa4f571_40 e = .exercised ∨
      review check_4b078fa4f571_40 e = .prohibited ↔ occurred check_4b078fa4f571_40 e :=
  event_iff check_4b078fa4f571_40 e
example : tests check_4b078fa4f571_40 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《重庆市计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570
原文节选
第三条（节选）　计算机信息系统的安全保护，应当保障计算机及配套设备、设施（含网络）的安全，
正向行为及其限定核对
-/
def check_8424cf1e4166_3 : Rule :=
  ⟨"计算机信息系统的安全保护，", .duty, none, "保障", "计算机及配套设备、设施（含网络）的安全"⟩
theorem rule_8424cf1e4166_3 (e : Evidence) :
    review check_8424cf1e4166_3 e = .fulfilled ∨ review check_8424cf1e4166_3 e = .exercised ∨
      review check_8424cf1e4166_3 e = .prohibited ↔ occurred check_8424cf1e4166_3 e :=
  event_iff check_8424cf1e4166_3 e
example : tests check_8424cf1e4166_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第五十六条（节选）　轨道交通运营线路应当设置安全保护区提示或者警示标志，
正向行为及其限定核对
-/
def check_ffbbccced29c_56 : Rule :=
  ⟨"轨道交通运营线路", .duty, none, "设置", "安全保护区提示或者警示标志"⟩
theorem rule_ffbbccced29c_56 (e : Evidence) :
    review check_ffbbccced29c_56 e = .fulfilled ∨ review check_ffbbccced29c_56 e = .exercised ∨
      review check_ffbbccced29c_56 e = .prohibited ↔ occurred check_ffbbccced29c_56 e :=
  event_iff check_ffbbccced29c_56 e
example : tests check_ffbbccced29c_56 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第十八条（节选）　申请从事出租汽车客运经营服务的驾驶人员，应当符合法律、法规、规章规定的相应条件，
正向行为及其限定核对
-/
def check_054a00526d21_18 : Rule :=
  ⟨"申请从事出租汽车客运经营服务的驾驶人员，", .duty, none, "符合", "法律、法规、规章规定的相应条件"⟩
theorem rule_054a00526d21_18 (e : Evidence) :
    review check_054a00526d21_18 e = .fulfilled ∨ review check_054a00526d21_18 e = .exercised ∨
      review check_054a00526d21_18 e = .prohibited ↔ occurred check_054a00526d21_18 e :=
  event_iff check_054a00526d21_18 e
example : tests check_054a00526d21_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第二十六条（节选）　出租汽车客运实行区域经营，不得从事起点和终点均在本营运区域外的载客业务，
禁止行为与对象同案核对
-/
def check_054a00526d21_26 : Rule :=
  ⟨"出租汽车客运实行区域经营，", .ban, none, "从事", "起点和终点均在本营运区域外的载客业务"⟩
theorem rule_054a00526d21_26 (e : Evidence) :
    review check_054a00526d21_26 e = .fulfilled ∨ review check_054a00526d21_26 e = .exercised ∨
      review check_054a00526d21_26 e = .prohibited ↔ occurred check_054a00526d21_26 e :=
  event_iff check_054a00526d21_26 e
example : tests check_054a00526d21_26 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第十三条（节选）　已经办理捐献登记手续的自然人的配偶、父母、子女应当尊重该自然人的捐献意愿。
正向行为及其限定核对
-/
def check_68808a260b78_13 : Rule :=
  ⟨"已经办理捐献登记手续的自然人的配偶、父母、子女", .duty, none, "尊重", "该自然人的捐献意愿"⟩
theorem rule_68808a260b78_13 (e : Evidence) :
    review check_68808a260b78_13 e = .fulfilled ∨ review check_68808a260b78_13 e = .exercised ∨
      review check_68808a260b78_13 e = .prohibited ↔ occurred check_68808a260b78_13 e :=
  event_iff check_68808a260b78_13 e
example : tests check_68808a260b78_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第七条（节选）　铁路运输企业、铁路建设单位等应当加强安全管理，
正向行为及其限定核对
-/
def check_a86ce9b2de09_7 : Rule :=
  ⟨"铁路运输企业、铁路建设单位等", .duty, none, "加强", "安全管理"⟩
theorem rule_a86ce9b2de09_7 (e : Evidence) :
    review check_a86ce9b2de09_7 e = .fulfilled ∨ review check_a86ce9b2de09_7 e = .exercised ∨
      review check_a86ce9b2de09_7 e = .prohibited ↔ occurred check_a86ce9b2de09_7 e :=
  event_iff check_a86ce9b2de09_7 e
example : tests check_a86ce9b2de09_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第九条（节选）　有防汛抗旱任务的其他部门和单位，应当确定防汛抗旱机构，
正向行为及其限定核对
-/
def check_fc6ab9ce9327_9 : Rule :=
  ⟨"有防汛抗旱任务的其他部门和单位，", .duty, none, "确定", "防汛抗旱机构"⟩
theorem rule_fc6ab9ce9327_9 (e : Evidence) :
    review check_fc6ab9ce9327_9 e = .fulfilled ∨ review check_fc6ab9ce9327_9 e = .exercised ∨
      review check_fc6ab9ce9327_9 e = .prohibited ↔ occurred check_fc6ab9ce9327_9 e :=
  event_iff check_fc6ab9ce9327_9 e
example : tests check_fc6ab9ce9327_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第十条（节选）　防汛抗旱任务较重的乡镇人民政府、街道办事处应当确定防汛抗旱机构，
正向行为及其限定核对
-/
def check_fc6ab9ce9327_10 : Rule :=
  ⟨"防汛抗旱任务较重的乡镇人民政府、街道办事处", .duty, none, "确定", "防汛抗旱机构"⟩
theorem rule_fc6ab9ce9327_10 (e : Evidence) :
    review check_fc6ab9ce9327_10 e = .fulfilled ∨ review check_fc6ab9ce9327_10 e = .exercised ∨
      review check_fc6ab9ce9327_10 e = .prohibited ↔ occurred check_fc6ab9ce9327_10 e :=
  event_iff check_fc6ab9ce9327_10 e
example : tests check_fc6ab9ce9327_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文节选
第十七条（节选）　新建、扩建、改建建设工程，应当达到抗震设防要求。
正向行为及其限定核对
-/
def check_552d0ab6a9d8_17 : Rule :=
  ⟨"新建、扩建、改建建设工程，", .duty, none, "达到", "抗震设防要求"⟩
theorem rule_552d0ab6a9d8_17 (e : Evidence) :
    review check_552d0ab6a9d8_17 e = .fulfilled ∨ review check_552d0ab6a9d8_17 e = .exercised ∨
      review check_552d0ab6a9d8_17 e = .prohibited ↔ occurred check_552d0ab6a9d8_17 e :=
  event_iff check_552d0ab6a9d8_17 e
example : tests check_552d0ab6a9d8_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第十七条（节选）　职工方协商代表在担任协商代表期间，用人单位无正当理由，不得调整其工作岗位、免除职务、降低职级，
禁止行为与对象同案核对
-/
def check_eb6d09f35f2d_17 : Rule :=
  ⟨"职工方协商代表在担任协商代表期间，用人单位无正当理由，", .ban, none, "调整", "其工作岗位、免除职务、降低职级"⟩
theorem rule_eb6d09f35f2d_17 (e : Evidence) :
    review check_eb6d09f35f2d_17 e = .fulfilled ∨ review check_eb6d09f35f2d_17 e = .exercised ∨
      review check_eb6d09f35f2d_17 e = .prohibited ↔ occurred check_eb6d09f35f2d_17 e :=
  event_iff check_eb6d09f35f2d_17 e
example : tests check_eb6d09f35f2d_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第三十八条（节选）　双方协商订立工资专项集体合同，应当符合国家和本市的相关规定，
正向行为及其限定核对
-/
def check_eb6d09f35f2d_38 : Rule :=
  ⟨"双方协商订立工资专项集体合同，", .duty, none, "符合", "国家和本市的相关规定"⟩
theorem rule_eb6d09f35f2d_38 (e : Evidence) :
    review check_eb6d09f35f2d_38 e = .fulfilled ∨ review check_eb6d09f35f2d_38 e = .exercised ∨
      review check_eb6d09f35f2d_38 e = .prohibited ↔ occurred check_eb6d09f35f2d_38 e :=
  event_iff check_eb6d09f35f2d_38 e
example : tests check_eb6d09f35f2d_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第二十一条（节选）　文化主管部门对本级人民政府批准公布的非物质文化遗产代表性项目，可以认定代表性传承人。
可选行为及其限定核对
-/
def check_004e049e1fa0_21 : Rule :=
  ⟨"文化主管部门对本级人民政府批准公布的非物质文化遗产代表性项目，", .option, none, "认定", "代表性传承人"⟩
theorem rule_004e049e1fa0_21 (e : Evidence) :
    review check_004e049e1fa0_21 e = .fulfilled ∨ review check_004e049e1fa0_21 e = .exercised ∨
      review check_004e049e1fa0_21 e = .prohibited ↔ occurred check_004e049e1fa0_21 e :=
  event_iff check_004e049e1fa0_21 e
example : tests check_004e049e1fa0_21 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第二十四条（节选）　对列入非物质文化遗产代表性项目名录的项目，本级文化主管部门应当认定保护单位。
正向行为及其限定核对
-/
def check_004e049e1fa0_24 : Rule :=
  ⟨"对列入非物质文化遗产代表性项目名录的项目，本级文化主管部门", .duty, none, "认定", "保护单位"⟩
theorem rule_004e049e1fa0_24 (e : Evidence) :
    review check_004e049e1fa0_24 e = .fulfilled ∨ review check_004e049e1fa0_24 e = .exercised ∨
      review check_004e049e1fa0_24 e = .prohibited ↔ occurred check_004e049e1fa0_24 e :=
  event_iff check_004e049e1fa0_24 e
example : tests check_004e049e1fa0_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第十八条（节选）　编制风景名胜区规划，应当采用招标等公平竞争的方式选择具有相应资质等级的单位承担。
正向行为及其限定核对
-/
def check_582f013a7e63_18 : Rule :=
  ⟨"编制风景名胜区规划，", .duty, none, "采用", "招标等公平竞争的方式选择具有相应资质等级的单位承担"⟩
theorem rule_582f013a7e63_18 (e : Evidence) :
    review check_582f013a7e63_18 e = .fulfilled ∨ review check_582f013a7e63_18 e = .exercised ∨
      review check_582f013a7e63_18 e = .prohibited ↔ occurred check_582f013a7e63_18 e :=
  event_iff check_582f013a7e63_18 e
example : tests check_582f013a7e63_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第十六条（节选）　记录和凭证保存期限应当符合本条例第十五条第二款的规定。
正向行为及其限定核对
-/
def check_979be1d2888f_16 : Rule :=
  ⟨"记录和凭证保存期限", .duty, none, "符合", "本条例第十五条第二款的规定"⟩
theorem rule_979be1d2888f_16 (e : Evidence) :
    review check_979be1d2888f_16 e = .fulfilled ∨ review check_979be1d2888f_16 e = .exercised ∨
      review check_979be1d2888f_16 e = .prohibited ↔ occurred check_979be1d2888f_16 e :=
  event_iff check_979be1d2888f_16 e
example : tests check_979be1d2888f_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
