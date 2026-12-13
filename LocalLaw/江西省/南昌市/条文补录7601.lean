import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第十八条（节选）　农贸市场开办者应当承担农贸市场日常管理责任。
正向行为及其限定核对
-/
def check_738bdd90df0a_18 : Rule :=
  ⟨"农贸市场开办者", .duty, none, "承担", "农贸市场日常管理责任"⟩
theorem rule_738bdd90df0a_18 (e : Evidence) :
    review check_738bdd90df0a_18 e = .fulfilled ∨ review check_738bdd90df0a_18 e = .exercised ∨
      review check_738bdd90df0a_18 e = .prohibited ↔ occurred check_738bdd90df0a_18 e :=
  event_iff check_738bdd90df0a_18 e
example : tests check_738bdd90df0a_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第五十二条（节选）　市、县（区）生态环境主管部门应当加强对温室气体排放的监督检查，
正向行为及其限定核对
-/
def check_ee196aaff2f9_52 : Rule :=
  ⟨"市、县（区）生态环境主管部门", .duty, none, "加强", "对温室气体排放的监督检查"⟩
theorem rule_ee196aaff2f9_52 (e : Evidence) :
    review check_ee196aaff2f9_52 e = .fulfilled ∨ review check_ee196aaff2f9_52 e = .exercised ∨
      review check_ee196aaff2f9_52 e = .prohibited ↔ occurred check_ee196aaff2f9_52 e :=
  event_iff check_ee196aaff2f9_52 e
example : tests check_ee196aaff2f9_52 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第四条（节选）　市、区（县）人民政府负责本条例的组织实施，应当建立养犬管理协调机制，
正向行为及其限定核对
-/
def check_9646b249413f_4 : Rule :=
  ⟨"市、区（县）人民政府负责本条例的组织实施，", .duty, none, "建立", "养犬管理协调机制"⟩
theorem rule_9646b249413f_4 (e : Evidence) :
    review check_9646b249413f_4 e = .fulfilled ∨ review check_9646b249413f_4 e = .exercised ∨
      review check_9646b249413f_4 e = .prohibited ↔ occurred check_9646b249413f_4 e :=
  event_iff check_9646b249413f_4 e
example : tests check_9646b249413f_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文节选
第十五条（节选）　军山湖保护范围内污染物的排放，应当达到国家或者地方规定的排放标准。
正向行为及其限定核对
-/
def check_ec0337586ab5_15 : Rule :=
  ⟨"军山湖保护范围内污染物的排放，", .duty, none, "达到", "国家或者地方规定的排放标准"⟩
theorem rule_ec0337586ab5_15 (e : Evidence) :
    review check_ec0337586ab5_15 e = .fulfilled ∨ review check_ec0337586ab5_15 e = .exercised ∨
      review check_ec0337586ab5_15 e = .prohibited ↔ occurred check_ec0337586ab5_15 e :=
  event_iff check_ec0337586ab5_15 e
example : tests check_ec0337586ab5_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第二十四条（节选）　旧城区改建，应当保护历史文化遗产和传统风貌，
正向行为及其限定核对
-/
def check_452da1ed019b_24 : Rule :=
  ⟨"旧城区改建，", .duty, none, "保护", "历史文化遗产和传统风貌"⟩
theorem rule_452da1ed019b_24 (e : Evidence) :
    review check_452da1ed019b_24 e = .fulfilled ∨ review check_452da1ed019b_24 e = .exercised ∨
      review check_452da1ed019b_24 e = .prohibited ↔ occurred check_452da1ed019b_24 e :=
  event_iff check_452da1ed019b_24 e
example : tests check_452da1ed019b_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌市城市中小学校用地保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df6dce50d5c
原文节选
第四条（节选）　中小学校的规划和建设应当纳入本市国民经济和社会发展计划、城市总体规划，
正向行为及其限定核对
-/
def check_df496f307854_4 : Rule :=
  ⟨"中小学校的规划和建设", .duty, none, "纳入", "本市国民经济和社会发展计划、城市总体规划"⟩
theorem rule_df496f307854_4 (e : Evidence) :
    review check_df496f307854_4 e = .fulfilled ∨ review check_df496f307854_4 e = .exercised ∨
      review check_df496f307854_4 e = .prohibited ↔ occurred check_df496f307854_4 e :=
  event_iff check_df496f307854_4 e
example : tests check_df496f307854_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌市城市中小学校用地保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df6dce50d5c
原文节选
第六条（节选）　现有中小学校用地未达到规定标准的，市自然资源主管部门应当规划预留用地，
正向行为及其限定核对
-/
def check_df496f307854_6 : Rule :=
  ⟨"现有中小学校用地未达到规定标准的，市自然资源主管部门", .duty, none, "规划", "预留用地"⟩
theorem rule_df496f307854_6 (e : Evidence) :
    review check_df496f307854_6 e = .fulfilled ∨ review check_df496f307854_6 e = .exercised ∨
      review check_df496f307854_6 e = .prohibited ↔ occurred check_df496f307854_6 e :=
  event_iff check_df496f307854_6 e
example : tests check_df496f307854_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌市城市中小学校用地保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df6dce50d5c
原文节选
第十条（节选）　中小学校应当加强对本学校用地使用的管理，
正向行为及其限定核对
-/
def check_df496f307854_10 : Rule :=
  ⟨"中小学校", .duty, none, "加强", "对本学校用地使用的管理"⟩
theorem rule_df496f307854_10 (e : Evidence) :
    review check_df496f307854_10 e = .fulfilled ∨ review check_df496f307854_10 e = .exercised ∨
      review check_df496f307854_10 e = .prohibited ↔ occurred check_df496f307854_10 e :=
  event_iff check_df496f307854_10 e
example : tests check_df496f307854_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第四十六条（节选）　城市供水企业应当加强生产工艺水的回收利用和供水管网的维护管理，
正向行为及其限定核对
-/
def check_76fc65901529_46 : Rule :=
  ⟨"城市供水企业", .duty, none, "加强", "生产工艺水的回收利用和供水管网的维护管理"⟩
theorem rule_76fc65901529_46 (e : Evidence) :
    review check_76fc65901529_46 e = .fulfilled ∨ review check_76fc65901529_46 e = .exercised ∨
      review check_76fc65901529_46 e = .prohibited ↔ occurred check_76fc65901529_46 e :=
  event_iff check_76fc65901529_46 e
example : tests check_76fc65901529_46 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第三十条（节选）　地下管线行业主管部门应当加强对本行业地下管线的监督和管理，
正向行为及其限定核对
-/
def check_34d68d0bc6cb_30 : Rule :=
  ⟨"地下管线行业主管部门", .duty, none, "加强", "对本行业地下管线的监督和管理"⟩
theorem rule_34d68d0bc6cb_30 (e : Evidence) :
    review check_34d68d0bc6cb_30 e = .fulfilled ∨ review check_34d68d0bc6cb_30 e = .exercised ∨
      review check_34d68d0bc6cb_30 e = .prohibited ↔ occurred check_34d68d0bc6cb_30 e :=
  event_iff check_34d68d0bc6cb_30 e
example : tests check_34d68d0bc6cb_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第十四条（节选）　在主、次干道两侧设置的招牌、指示牌、遮阳棚等设施，应当符合城市容貌标准，
正向行为及其限定核对
-/
def check_839286ba6fc9_14 : Rule :=
  ⟨"在主、次干道两侧设置的招牌、指示牌、遮阳棚等设施，", .duty, none, "符合", "城市容貌标准"⟩
theorem rule_839286ba6fc9_14 (e : Evidence) :
    review check_839286ba6fc9_14 e = .fulfilled ∨ review check_839286ba6fc9_14 e = .exercised ∨
      review check_839286ba6fc9_14 e = .prohibited ↔ occurred check_839286ba6fc9_14 e :=
  event_iff check_839286ba6fc9_14 e
example : tests check_839286ba6fc9_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第十七条（节选）　在市区内运行的交通运输工具应当保持车内和外形整洁。
正向行为及其限定核对
-/
def check_839286ba6fc9_17 : Rule :=
  ⟨"在市区内运行的交通运输工具", .duty, none, "保持", "车内和外形整洁"⟩
theorem rule_839286ba6fc9_17 (e : Evidence) :
    review check_839286ba6fc9_17 e = .fulfilled ∨ review check_839286ba6fc9_17 e = .exercised ∨
      review check_839286ba6fc9_17 e = .prohibited ↔ occurred check_839286ba6fc9_17 e :=
  event_iff check_839286ba6fc9_17 e
example : tests check_839286ba6fc9_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第二十四条（节选）　房屋装修垃圾和大件生活废弃物不得乱倒乱扔，
禁止行为与对象同案核对
-/
def check_839286ba6fc9_24 : Rule :=
  ⟨"房屋装修垃圾和大件生活废弃物", .ban, none, "乱倒", "乱扔"⟩
theorem rule_839286ba6fc9_24 (e : Evidence) :
    review check_839286ba6fc9_24 e = .fulfilled ∨ review check_839286ba6fc9_24 e = .exercised ∨
      review check_839286ba6fc9_24 e = .prohibited ↔ occurred check_839286ba6fc9_24 e :=
  event_iff check_839286ba6fc9_24 e
example : tests check_839286ba6fc9_24 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第三十七条（节选）　公共厕所应当保持清洁卫生。
正向行为及其限定核对
-/
def check_839286ba6fc9_37 : Rule :=
  ⟨"公共厕所", .duty, none, "保持", "清洁卫生"⟩
theorem rule_839286ba6fc9_37 (e : Evidence) :
    review check_839286ba6fc9_37 e = .fulfilled ∨ review check_839286ba6fc9_37 e = .exercised ∨
      review check_839286ba6fc9_37 e = .prohibited ↔ occurred check_839286ba6fc9_37 e :=
  event_iff check_839286ba6fc9_37 e
example : tests check_839286ba6fc9_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌市娱乐场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea
原文节选
第十一条（节选）　歌舞娱乐场所设置的包厢、包间内不得设置隔断，
禁止行为与对象同案核对
-/
def check_5a1376be7a81_11 : Rule :=
  ⟨"歌舞娱乐场所设置的包厢、包间内", .ban, none, "设置", "隔断"⟩
theorem rule_5a1376be7a81_11 (e : Evidence) :
    review check_5a1376be7a81_11 e = .fulfilled ∨ review check_5a1376be7a81_11 e = .exercised ∨
      review check_5a1376be7a81_11 e = .prohibited ↔ occurred check_5a1376be7a81_11 e :=
  event_iff check_5a1376be7a81_11 e
example : tests check_5a1376be7a81_11 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《南昌市娱乐场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea
原文节选
第十二条（节选）　游艺娱乐场所不得设置具有赌博功能的电子游戏机机型、机种、电路板等游戏设施设备，
禁止行为与对象同案核对
-/
def check_5a1376be7a81_12 : Rule :=
  ⟨"游艺娱乐场所", .ban, none, "设置", "具有赌博功能的电子游戏机机型、机种、电路板等游戏设施设备"⟩
theorem rule_5a1376be7a81_12 (e : Evidence) :
    review check_5a1376be7a81_12 e = .fulfilled ∨ review check_5a1376be7a81_12 e = .exercised ∨
      review check_5a1376be7a81_12 e = .prohibited ↔ occurred check_5a1376be7a81_12 e :=
  event_iff check_5a1376be7a81_12 e
example : tests check_5a1376be7a81_12 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《南昌市工业园区环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d
原文节选
第十四条（节选）　工业园区排水管网应当实行雨污分流。
正向行为及其限定核对
-/
def check_6c695ef1562d_14 : Rule :=
  ⟨"工业园区排水管网", .duty, none, "实行", "雨污分流"⟩
theorem rule_6c695ef1562d_14 (e : Evidence) :
    review check_6c695ef1562d_14 e = .fulfilled ∨ review check_6c695ef1562d_14 e = .exercised ∨
      review check_6c695ef1562d_14 e = .prohibited ↔ occurred check_6c695ef1562d_14 e :=
  event_iff check_6c695ef1562d_14 e
example : tests check_6c695ef1562d_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文节选
第八条（节选）　建设工程开工前，建设单位应当依法办理施工许可证，
正向行为及其限定核对
-/
def check_dd59a274bea0_8 : Rule :=
  ⟨"建设工程开工前，建设单位", .duty, (some "依法"), "办理", "施工许可证"⟩
theorem rule_dd59a274bea0_8 (e : Evidence) :
    review check_dd59a274bea0_8 e = .fulfilled ∨ review check_dd59a274bea0_8 e = .exercised ∨
      review check_dd59a274bea0_8 e = .prohibited ↔ occurred check_dd59a274bea0_8 e :=
  event_iff check_dd59a274bea0_8 e
example : tests check_dd59a274bea0_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第十四条（节选）　房屋装修不得危及房屋使用安全，
禁止行为与对象同案核对
-/
def check_b95c3b1f5bf4_14 : Rule :=
  ⟨"房屋装修", .ban, none, "危及", "房屋使用安全"⟩
theorem rule_b95c3b1f5bf4_14 (e : Evidence) :
    review check_b95c3b1f5bf4_14 e = .fulfilled ∨ review check_b95c3b1f5bf4_14 e = .exercised ∨
      review check_b95c3b1f5bf4_14 e = .prohibited ↔ occurred check_b95c3b1f5bf4_14 e :=
  event_iff check_b95c3b1f5bf4_14 e
example : tests check_b95c3b1f5bf4_14 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《南昌市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d
原文节选
第二十条（节选）　本条例第十六条至第十九条规定的场所和公共汽车、电车和轨道交通工具内应当设立相应的优待标志。
正向行为及其限定核对
-/
def check_608bec242744_20 : Rule :=
  ⟨"本条例第十六条至第十九条规定的场所和公共汽车、电车和轨道交通工具内", .duty, none, "设立", "相应的优待标志"⟩
theorem rule_608bec242744_20 (e : Evidence) :
    review check_608bec242744_20 e = .fulfilled ∨ review check_608bec242744_20 e = .exercised ∨
      review check_608bec242744_20 e = .prohibited ↔ occurred check_608bec242744_20 e :=
  event_iff check_608bec242744_20 e
example : tests check_608bec242744_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第四十六条（节选）　燃气主管部门和其他有关部门的燃气管理工作应当纳入市、县（区）城市综合管理工作考核范围。
正向行为及其限定核对
-/
def check_dfc427545f59_46 : Rule :=
  ⟨"燃气主管部门和其他有关部门的燃气管理工作", .duty, none, "纳入", "市、县（区）城市综合管理工作考核范围"⟩
theorem rule_dfc427545f59_46 (e : Evidence) :
    review check_dfc427545f59_46 e = .fulfilled ∨ review check_dfc427545f59_46 e = .exercised ∨
      review check_dfc427545f59_46 e = .prohibited ↔ occurred check_dfc427545f59_46 e :=
  event_iff check_dfc427545f59_46 e
example : tests check_dfc427545f59_46 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第二十一条（节选）　财政性科学技术资金可以采取无偿资助、资本金投入、贷款贴息、风险投资、偿还性资助等方式使用，
可选行为及其限定核对
-/
def check_6314b74d9d4b_21 : Rule :=
  ⟨"财政性科学技术资金", .option, none, "采取", "无偿资助、资本金投入、贷款贴息、风险投资、偿还性资助等方式使用"⟩
theorem rule_6314b74d9d4b_21 (e : Evidence) :
    review check_6314b74d9d4b_21 e = .fulfilled ∨ review check_6314b74d9d4b_21 e = .exercised ∨
      review check_6314b74d9d4b_21 e = .prohibited ↔ occurred check_6314b74d9d4b_21 e :=
  event_iff check_6314b74d9d4b_21 e
example : tests check_6314b74d9d4b_21 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第二十四条（节选）　科学技术计划项目资金投入部门或者单位对资金的使用情况应当加强监督、检查，
正向行为及其限定核对
-/
def check_6314b74d9d4b_24 : Rule :=
  ⟨"科学技术计划项目资金投入部门或者单位对资金的使用情况", .duty, none, "加强", "监督、检查"⟩
theorem rule_6314b74d9d4b_24 (e : Evidence) :
    review check_6314b74d9d4b_24 e = .fulfilled ∨ review check_6314b74d9d4b_24 e = .exercised ∨
      review check_6314b74d9d4b_24 e = .prohibited ↔ occurred check_6314b74d9d4b_24 e :=
  event_iff check_6314b74d9d4b_24 e
example : tests check_6314b74d9d4b_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第二十九条（节选）　对增加科学技术投入以及在科学技术资金使用和管理中取得显著经济、社会效益的单位和个人，市以及县、区人民政府和有关行政部门应当给予表彰、奖励。
正向行为及其限定核对
-/
def check_6314b74d9d4b_29 : Rule :=
  ⟨"对增加科学技术投入以及在科学技术资金使用和管理中取得显著经济、社会效益的单位和个人，市以及县、区人民政府和有关行政部门", .duty, none, "给予", "表彰、奖励"⟩
theorem rule_6314b74d9d4b_29 (e : Evidence) :
    review check_6314b74d9d4b_29 e = .fulfilled ∨ review check_6314b74d9d4b_29 e = .exercised ∨
      review check_6314b74d9d4b_29 e = .prohibited ↔ occurred check_6314b74d9d4b_29 e :=
  event_iff check_6314b74d9d4b_29 e
example : tests check_6314b74d9d4b_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
原文节选
第四条（节选）　粉煤灰综合利用应当贯彻谁排放、谁治理，
正向行为及其限定核对
-/
def check_9c8449e245f8_4 : Rule :=
  ⟨"粉煤灰综合利用", .duty, none, "贯彻", "谁排放、谁治理"⟩
theorem rule_9c8449e245f8_4 (e : Evidence) :
    review check_9c8449e245f8_4 e = .fulfilled ∨ review check_9c8449e245f8_4 e = .exercised ∨
      review check_9c8449e245f8_4 e = .prohibited ↔ occurred check_9c8449e245f8_4 e :=
  event_iff check_9c8449e245f8_4 e
example : tests check_9c8449e245f8_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第三条（节选）　职业教育应当贯彻国家教育方针，
正向行为及其限定核对
-/
def check_d4e08f31507b_3 : Rule :=
  ⟨"职业教育", .duty, none, "贯彻", "国家教育方针"⟩
theorem rule_d4e08f31507b_3 (e : Evidence) :
    review check_d4e08f31507b_3 e = .fulfilled ∨ review check_d4e08f31507b_3 e = .exercised ∨
      review check_d4e08f31507b_3 e = .prohibited ↔ occurred check_d4e08f31507b_3 e :=
  event_iff check_d4e08f31507b_3 e
example : tests check_d4e08f31507b_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第四十四条（节选）　在轨道交通地面线路或者高架线路两侧新建、改建、扩建建（构）筑物或者种植树木的，不得妨碍行车瞭望，
禁止行为与对象同案核对
-/
def check_28c96519ed73_44 : Rule :=
  ⟨"在轨道交通地面线路或者高架线路两侧新建、改建、扩建建（构）筑物或者种植树木的，", .ban, none, "妨碍", "行车瞭望"⟩
theorem rule_28c96519ed73_44 (e : Evidence) :
    review check_28c96519ed73_44 e = .fulfilled ∨ review check_28c96519ed73_44 e = .exercised ∨
      review check_28c96519ed73_44 e = .prohibited ↔ occurred check_28c96519ed73_44 e :=
  event_iff check_28c96519ed73_44 e
example : tests check_28c96519ed73_44 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第二十八条（节选）　生态环境、林业等有关部门应当加强饮用水水源保护区及相关流域、区域的生态保护，
正向行为及其限定核对
-/
def check_acf80030145a_28 : Rule :=
  ⟨"生态环境、林业等有关部门", .duty, none, "加强", "饮用水水源保护区及相关流域、区域的生态保护"⟩
theorem rule_acf80030145a_28 (e : Evidence) :
    review check_acf80030145a_28 e = .fulfilled ∨ review check_acf80030145a_28 e = .exercised ∨
      review check_acf80030145a_28 e = .prohibited ↔ occurred check_acf80030145a_28 e :=
  event_iff check_acf80030145a_28 e
example : tests check_acf80030145a_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第四十六条（节选）　高新区所在地的人民政府要加强高新区内的社区建设，高新区管理机构对高新区内的社区建设应当予以支持和配合。
正向行为及其限定核对
-/
def check_047e107cf487_46 : Rule :=
  ⟨"高新区所在地的人民政府要加强高新区内的社区建设，高新区管理机构对高新区内的社区建设", .duty, none, "予以", "支持和配合"⟩
theorem rule_047e107cf487_46 (e : Evidence) :
    review check_047e107cf487_46 e = .fulfilled ∨ review check_047e107cf487_46 e = .exercised ∨
      review check_047e107cf487_46 e = .prohibited ↔ occurred check_047e107cf487_46 e :=
  event_iff check_047e107cf487_46 e
example : tests check_047e107cf487_46 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
