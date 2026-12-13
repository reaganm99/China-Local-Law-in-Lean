import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第九条（节选）　广播、电视、互联网络等媒体应当设置全民健身活动的专题或者专栏，
正向行为及其限定核对
-/
def check_3a09da08384f_9 : Rule :=
  ⟨"广播、电视、互联网络等媒体", .duty, none, "设置", "全民健身活动的专题或者专栏"⟩
theorem rule_3a09da08384f_9 (e : Evidence) :
    review check_3a09da08384f_9 e = .fulfilled ∨ review check_3a09da08384f_9 e = .exercised ∨
      review check_3a09da08384f_9 e = .prohibited ↔ occurred check_3a09da08384f_9 e :=
  event_iff check_3a09da08384f_9 e
example : tests check_3a09da08384f_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第二十三条（节选）　常委会应当选择综合性、基础性、全局性的法规议案，
正向行为及其限定核对
-/
def check_f42f8f9dbd44_23 : Rule :=
  ⟨"常委会", .duty, none, "选择", "综合性、基础性、全局性的法规议案"⟩
theorem rule_f42f8f9dbd44_23 (e : Evidence) :
    review check_f42f8f9dbd44_23 e = .fulfilled ∨ review check_f42f8f9dbd44_23 e = .exercised ∨
      review check_f42f8f9dbd44_23 e = .prohibited ↔ occurred check_f42f8f9dbd44_23 e :=
  event_iff check_f42f8f9dbd44_23 e
example : tests check_f42f8f9dbd44_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文节选
第二十一条（节选）　架设或者埋设管线的单位应当保持管线及附属设施完好，
正向行为及其限定核对
-/
def check_2c9bd2872cb0_21 : Rule :=
  ⟨"架设或者埋设管线的单位", .duty, none, "保持", "管线及附属设施完好"⟩
theorem rule_2c9bd2872cb0_21 (e : Evidence) :
    review check_2c9bd2872cb0_21 e = .fulfilled ∨ review check_2c9bd2872cb0_21 e = .exercised ∨
      review check_2c9bd2872cb0_21 e = .prohibited ↔ occurred check_2c9bd2872cb0_21 e :=
  event_iff check_2c9bd2872cb0_21 e
example : tests check_2c9bd2872cb0_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文节选
第二十六条（节选）　环境卫生作业单位应当提高机械化作业率，
正向行为及其限定核对
-/
def check_2c9bd2872cb0_26 : Rule :=
  ⟨"环境卫生作业单位", .duty, none, "提高", "机械化作业率"⟩
theorem rule_2c9bd2872cb0_26 (e : Evidence) :
    review check_2c9bd2872cb0_26 e = .fulfilled ∨ review check_2c9bd2872cb0_26 e = .exercised ∨
      review check_2c9bd2872cb0_26 e = .prohibited ↔ occurred check_2c9bd2872cb0_26 e :=
  event_iff check_2c9bd2872cb0_26 e
example : tests check_2c9bd2872cb0_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第十四条（节选）　房地产开发企业预售商品房，应当取得商品房预售许可证。
正向行为及其限定核对
-/
def check_988c0010ec3c_14 : Rule :=
  ⟨"房地产开发企业预售商品房，", .duty, none, "取得", "商品房预售许可证"⟩
theorem rule_988c0010ec3c_14 (e : Evidence) :
    review check_988c0010ec3c_14 e = .fulfilled ∨ review check_988c0010ec3c_14 e = .exercised ∨
      review check_988c0010ec3c_14 e = .prohibited ↔ occurred check_988c0010ec3c_14 e :=
  event_iff check_988c0010ec3c_14 e
example : tests check_988c0010ec3c_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第八条（节选）　街道办事处、乡镇人民政府应当推动设立业主大会和业主委员会，
正向行为及其限定核对
-/
def check_25c00395baee_8 : Rule :=
  ⟨"街道办事处、乡镇人民政府", .duty, none, "推动", "设立业主大会和业主委员会"⟩
theorem rule_25c00395baee_8 (e : Evidence) :
    review check_25c00395baee_8 e = .fulfilled ∨ review check_25c00395baee_8 e = .exercised ∨
      review check_25c00395baee_8 e = .prohibited ↔ occurred check_25c00395baee_8 e :=
  event_iff check_25c00395baee_8 e
example : tests check_25c00395baee_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第三十二条（节选）　工业聚集区、产业园区的管理机构应当做好本区域生态环境基础设施规划，
正向行为及其限定核对
-/
def check_f9474c35c808_32 : Rule :=
  ⟨"工业聚集区、产业园区的管理机构", .duty, none, "做好", "本区域生态环境基础设施规划"⟩
theorem rule_f9474c35c808_32 (e : Evidence) :
    review check_f9474c35c808_32 e = .fulfilled ∨ review check_f9474c35c808_32 e = .exercised ∨
      review check_f9474c35c808_32 e = .prohibited ↔ occurred check_f9474c35c808_32 e :=
  event_iff check_f9474c35c808_32 e
example : tests check_f9474c35c808_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文节选
第六条（节选）　上级工会应当给予支持和帮助。
正向行为及其限定核对
-/
def check_eebbfd0624f9_6 : Rule :=
  ⟨"上级工会", .duty, none, "给予", "支持和帮助"⟩
theorem rule_eebbfd0624f9_6 (e : Evidence) :
    review check_eebbfd0624f9_6 e = .fulfilled ∨ review check_eebbfd0624f9_6 e = .exercised ∨
      review check_eebbfd0624f9_6 e = .prohibited ↔ occurred check_eebbfd0624f9_6 e :=
  event_iff check_eebbfd0624f9_6 e
example : tests check_eebbfd0624f9_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文节选
第十条（节选）　劳动关系双方协商确定工资等事项，应当符合国家法律法规规定，
正向行为及其限定核对
-/
def check_eebbfd0624f9_10 : Rule :=
  ⟨"劳动关系双方协商确定工资等事项，", .duty, none, "符合", "国家法律法规规定"⟩
theorem rule_eebbfd0624f9_10 (e : Evidence) :
    review check_eebbfd0624f9_10 e = .fulfilled ∨ review check_eebbfd0624f9_10 e = .exercised ∨
      review check_eebbfd0624f9_10 e = .prohibited ↔ occurred check_eebbfd0624f9_10 e :=
  event_iff check_eebbfd0624f9_10 e
example : tests check_eebbfd0624f9_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文节选
第二十条（节选）　协商代表应当维护企业的正常生产、经营和工作秩序，
正向行为及其限定核对
-/
def check_eebbfd0624f9_20 : Rule :=
  ⟨"协商代表", .duty, none, "维护", "企业的正常生产、经营和工作秩序"⟩
theorem rule_eebbfd0624f9_20 (e : Evidence) :
    review check_eebbfd0624f9_20 e = .fulfilled ∨ review check_eebbfd0624f9_20 e = .exercised ∨
      review check_eebbfd0624f9_20 e = .prohibited ↔ occurred check_eebbfd0624f9_20 e :=
  event_iff check_eebbfd0624f9_20 e
example : tests check_eebbfd0624f9_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
