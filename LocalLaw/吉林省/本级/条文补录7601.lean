import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第四条（节选）　乡镇人民代表大会工作经费和代表活动经费，应当列入本级财政预算，
正向行为及其限定核对
-/
def check_337714c0de42_4 : Rule :=
  ⟨"乡镇人民代表大会工作经费和代表活动经费，", .duty, none, "列入", "本级财政预算"⟩
theorem rule_337714c0de42_4 (e : Evidence) :
    review check_337714c0de42_4 e = .fulfilled ∨ review check_337714c0de42_4 e = .exercised ∨
      review check_337714c0de42_4 e = .prohibited ↔ occurred check_337714c0de42_4 e :=
  event_iff check_337714c0de42_4 e
example : tests check_337714c0de42_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第三十条（节选）　乡镇人民政府和街道办事处应当严格执行罚缴分离和收支两条线管理制度，
正向行为及其限定核对
-/
def check_d04c90d55be5_30 : Rule :=
  ⟨"乡镇人民政府和街道办事处", .duty, (some "严格"), "执行", "罚缴分离和收支两条线管理制度"⟩
theorem rule_d04c90d55be5_30 (e : Evidence) :
    review check_d04c90d55be5_30 e = .fulfilled ∨ review check_d04c90d55be5_30 e = .exercised ∨
      review check_d04c90d55be5_30 e = .prohibited ↔ occurred check_d04c90d55be5_30 e :=
  event_iff check_d04c90d55be5_30 e
example : tests check_d04c90d55be5_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《吉林省人民代表大会常务委员会批准民族自治地方自治条例和单行条例工作程序的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975dd01e807091
原文节选
第三条（节选）　省人大常委会批准民族自治地方自治条例和单行条例应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_43fe1e81f13c_3 : Rule :=
  ⟨"省人大常委会批准民族自治地方自治条例和单行条例", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_43fe1e81f13c_3 (e : Evidence) :
    review check_43fe1e81f13c_3 e = .fulfilled ∨ review check_43fe1e81f13c_3 e = .exercised ∨
      review check_43fe1e81f13c_3 e = .prohibited ↔ occurred check_43fe1e81f13c_3 e :=
  event_iff check_43fe1e81f13c_3 e
example : tests check_43fe1e81f13c_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第十九条（节选）　市场监督管理、税务、人力资源和社会保障等部门以及相关经营许可机关应当优化经营主体注销办理流程，
正向行为及其限定核对
-/
def check_f3f86511181f_19 : Rule :=
  ⟨"市场监督管理、税务、人力资源和社会保障等部门以及相关经营许可机关", .duty, none, "优化", "经营主体注销办理流程"⟩
theorem rule_f3f86511181f_19 (e : Evidence) :
    review check_f3f86511181f_19 e = .fulfilled ∨ review check_f3f86511181f_19 e = .exercised ∨
      review check_f3f86511181f_19 e = .prohibited ↔ occurred check_f3f86511181f_19 e :=
  event_iff check_f3f86511181f_19 e
example : tests check_f3f86511181f_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第二十七条（节选）　各级人民政府和有关部门在招商引资过程中承诺的投资政策和优惠条件，不得违背法律、法规、规章和国家规定，
禁止行为与对象同案核对
-/
def check_f3f86511181f_27 : Rule :=
  ⟨"各级人民政府和有关部门在招商引资过程中承诺的投资政策和优惠条件，", .ban, none, "违背", "法律、法规、规章和国家规定"⟩
theorem rule_f3f86511181f_27 (e : Evidence) :
    review check_f3f86511181f_27 e = .fulfilled ∨ review check_f3f86511181f_27 e = .exercised ∨
      review check_f3f86511181f_27 e = .prohibited ↔ occurred check_f3f86511181f_27 e :=
  event_iff check_f3f86511181f_27 e
example : tests check_f3f86511181f_27 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第五十二条（节选）　各级人民政府和有关部门应当保障各类经营主体依法平等使用土地、劳动力、资本、技术、数据、资源环境等各类生产要素和公共服务资源；
正向行为及其限定核对
-/
def check_f3f86511181f_52 : Rule :=
  ⟨"各级人民政府和有关部门", .duty, none, "保障", "各类经营主体依法平等使用土地、劳动力、资本、技术、数据、资源环境等各类生产要素和公共服务资源"⟩
theorem rule_f3f86511181f_52 (e : Evidence) :
    review check_f3f86511181f_52 e = .fulfilled ∨ review check_f3f86511181f_52 e = .exercised ∨
      review check_f3f86511181f_52 e = .prohibited ↔ occurred check_f3f86511181f_52 e :=
  event_iff check_f3f86511181f_52 e
example : tests check_f3f86511181f_52 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第九十六条（节选）　新闻媒体应当进行客观、真实、公正报道，
正向行为及其限定核对
-/
def check_f3f86511181f_96 : Rule :=
  ⟨"新闻媒体", .duty, none, "进行", "客观、真实、公正报道"⟩
theorem rule_f3f86511181f_96 (e : Evidence) :
    review check_f3f86511181f_96 e = .fulfilled ∨ review check_f3f86511181f_96 e = .exercised ∨
      review check_f3f86511181f_96 e = .prohibited ↔ occurred check_f3f86511181f_96 e :=
  event_iff check_f3f86511181f_96 e
example : tests check_f3f86511181f_96 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a215543401142
原文节选
第十二条（节选）　县级、乡镇人民政府（街道办事处）应当加强乡镇（街道）综合性文化服务中心的管理，
正向行为及其限定核对
-/
def check_46c110c3a547_12 : Rule :=
  ⟨"县级、乡镇人民政府（街道办事处）", .duty, none, "加强", "乡镇（街道）综合性文化服务中心的管理"⟩
theorem rule_46c110c3a547_12 (e : Evidence) :
    review check_46c110c3a547_12 e = .fulfilled ∨ review check_46c110c3a547_12 e = .exercised ∨
      review check_46c110c3a547_12 e = .prohibited ↔ occurred check_46c110c3a547_12 e :=
  event_iff check_46c110c3a547_12 e
example : tests check_46c110c3a547_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第七条（节选）　其他任何组织、个人不得从事公证业务、使用公证名称。
禁止行为与对象同案核对
-/
def check_250f28f7f8c9_7 : Rule :=
  ⟨"其他任何组织、个人", .ban, none, "从事", "公证业务、使用公证名称"⟩
theorem rule_250f28f7f8c9_7 (e : Evidence) :
    review check_250f28f7f8c9_7 e = .fulfilled ∨ review check_250f28f7f8c9_7 e = .exercised ∨
      review check_250f28f7f8c9_7 e = .prohibited ↔ occurred check_250f28f7f8c9_7 e :=
  event_iff check_250f28f7f8c9_7 e
example : tests check_250f28f7f8c9_7 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第六条（节选）　农业机械生产者应当具备国家或者行业要求的生产条件。
正向行为及其限定核对
-/
def check_5659c0141131_6 : Rule :=
  ⟨"农业机械生产者", .duty, none, "具备", "国家或者行业要求的生产条件"⟩
theorem rule_5659c0141131_6 (e : Evidence) :
    review check_5659c0141131_6 e = .fulfilled ∨ review check_5659c0141131_6 e = .exercised ∨
      review check_5659c0141131_6 e = .prohibited ↔ occurred check_5659c0141131_6 e :=
  event_iff check_5659c0141131_6 e
example : tests check_5659c0141131_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第二十六条（节选）　开办农业机械驾驶培训业务的学校和培训班，应当依法办理工商营业执照，
正向行为及其限定核对
-/
def check_5659c0141131_26 : Rule :=
  ⟨"开办农业机械驾驶培训业务的学校和培训班，", .duty, (some "依法"), "办理", "工商营业执照"⟩
theorem rule_5659c0141131_26 (e : Evidence) :
    review check_5659c0141131_26 e = .fulfilled ∨ review check_5659c0141131_26 e = .exercised ∨
      review check_5659c0141131_26 e = .prohibited ↔ occurred check_5659c0141131_26 e :=
  event_iff check_5659c0141131_26 e
example : tests check_5659c0141131_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第三十五条（节选）　全面、真实、准确地标注种子类别、品种名称、审定或者登记编号、质量指标、主要性状、主要栽培措施、适应性、风险提示等内容，不得进行虚假宣传，
禁止行为与对象同案核对
-/
def check_77ac511e913e_35 : Rule :=
  ⟨"全面、真实、准确地标注种子类别、品种名称、审定或者登记编号、质量指标、主要性状、主要栽培措施、适应性、风险提示等内容，", .ban, none, "进行", "虚假宣传"⟩
theorem rule_77ac511e913e_35 (e : Evidence) :
    review check_77ac511e913e_35 e = .fulfilled ∨ review check_77ac511e913e_35 e = .exercised ∨
      review check_77ac511e913e_35 e = .prohibited ↔ occurred check_77ac511e913e_35 e :=
  event_iff check_77ac511e913e_35 e
example : tests check_77ac511e913e_35 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《吉林省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90
原文节选
第二十六条（节选）　供水单位应当保证正常供水，
正向行为及其限定核对
-/
def check_14a4fb4679e8_26 : Rule :=
  ⟨"供水单位", .duty, none, "保证", "正常供水"⟩
theorem rule_14a4fb4679e8_26 (e : Evidence) :
    review check_14a4fb4679e8_26 e = .fulfilled ∨ review check_14a4fb4679e8_26 e = .exercised ∨
      review check_14a4fb4679e8_26 e = .prohibited ↔ occurred check_14a4fb4679e8_26 e :=
  event_iff check_14a4fb4679e8_26 e
example : tests check_14a4fb4679e8_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第八条（节选）　农村公路建设应当充分利用现有道路进行改建和扩建。
正向行为及其限定核对
-/
def check_2bc483dbde76_8 : Rule :=
  ⟨"农村公路建设", .duty, (some "充分"), "利用", "现有道路进行改建和扩建"⟩
theorem rule_2bc483dbde76_8 (e : Evidence) :
    review check_2bc483dbde76_8 e = .fulfilled ∨ review check_2bc483dbde76_8 e = .exercised ∨
      review check_2bc483dbde76_8 e = .prohibited ↔ occurred check_2bc483dbde76_8 e :=
  event_iff check_2bc483dbde76_8 e
example : tests check_2bc483dbde76_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第十二条（节选）　通过家庭承包取得的土地承包经营权可以依法采取转包、出租、互换、转让、入股或者其他方式流转。
可选行为及其限定核对
-/
def check_a225ee1f527c_12 : Rule :=
  ⟨"通过家庭承包取得的土地承包经营权", .option, (some "依法"), "采取", "转包、出租、互换、转让、入股或者其他方式流转"⟩
theorem rule_a225ee1f527c_12 (e : Evidence) :
    review check_a225ee1f527c_12 e = .fulfilled ∨ review check_a225ee1f527c_12 e = .exercised ∨
      review check_a225ee1f527c_12 e = .prohibited ↔ occurred check_a225ee1f527c_12 e :=
  event_iff check_a225ee1f527c_12 e
example : tests check_a225ee1f527c_12 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第十五条（节选）　乡（镇）人民政府、村集体经济组织或者村民委员会未经承包方同意，不得强制租赁承包方的承包地再进行转租或转包，
禁止行为与对象同案核对
-/
def check_a225ee1f527c_15 : Rule :=
  ⟨"乡（镇）人民政府、村集体经济组织或者村民委员会未经承包方同意，", .ban, none, "强制", "租赁承包方的承包地再进行转租或转包"⟩
theorem rule_a225ee1f527c_15 (e : Evidence) :
    review check_a225ee1f527c_15 e = .fulfilled ∨ review check_a225ee1f527c_15 e = .exercised ∨
      review check_a225ee1f527c_15 e = .prohibited ↔ occurred check_a225ee1f527c_15 e :=
  event_iff check_a225ee1f527c_15 e
example : tests check_a225ee1f527c_15 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第十五条（节选）　在扶贫开发对象识别确定过程中，任何单位和个人不得采取弄虚作假或者胁迫等不正当手段，
禁止行为与对象同案核对
-/
def check_60469e0e59da_15 : Rule :=
  ⟨"在扶贫开发对象识别确定过程中，任何单位和个人", .ban, none, "采取", "弄虚作假或者胁迫等不正当手段"⟩
theorem rule_60469e0e59da_15 (e : Evidence) :
    review check_60469e0e59da_15 e = .fulfilled ∨ review check_60469e0e59da_15 e = .exercised ∨
      review check_60469e0e59da_15 e = .prohibited ↔ occurred check_60469e0e59da_15 e :=
  event_iff check_60469e0e59da_15 e
example : tests check_60469e0e59da_15 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第二十一条（节选）　乡镇供水工程建设必须符合水行政主管部门批准的农村水利总体规划，
正向行为及其限定核对
-/
def check_0499cfb75e65_21 : Rule :=
  ⟨"乡镇供水工程建设", .duty, none, "符合", "水行政主管部门批准的农村水利总体规划"⟩
theorem rule_0499cfb75e65_21 (e : Evidence) :
    review check_0499cfb75e65_21 e = .fulfilled ∨ review check_0499cfb75e65_21 e = .exercised ∨
      review check_0499cfb75e65_21 e = .prohibited ↔ occurred check_0499cfb75e65_21 e :=
  event_iff check_0499cfb75e65_21 e
example : tests check_0499cfb75e65_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第二十九条（节选）　任何单位和个人占用灌溉水源、灌排工程设施，必须事先提请有管辖权的水行政主管部门批准。
正向行为及其限定核对
-/
def check_0499cfb75e65_29 : Rule :=
  ⟨"任何单位和个人占用灌溉水源、灌排工程设施，", .duty, (some "事先"), "提请", "有管辖权的水行政主管部门批准"⟩
theorem rule_0499cfb75e65_29 (e : Evidence) :
    review check_0499cfb75e65_29 e = .fulfilled ∨ review check_0499cfb75e65_29 e = .exercised ∨
      review check_0499cfb75e65_29 e = .prohibited ↔ occurred check_0499cfb75e65_29 e :=
  event_iff check_0499cfb75e65_29 e
example : tests check_0499cfb75e65_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第三十八条（节选）　非全日制用工双方当事人可以订立口头协议，
可选行为及其限定核对
-/
def check_3d8c3a79e706_38 : Rule :=
  ⟨"非全日制用工双方当事人", .option, none, "订立", "口头协议"⟩
theorem rule_3d8c3a79e706_38 (e : Evidence) :
    review check_3d8c3a79e706_38 e = .fulfilled ∨ review check_3d8c3a79e706_38 e = .exercised ∨
      review check_3d8c3a79e706_38 e = .prohibited ↔ occurred check_3d8c3a79e706_38 e :=
  event_iff check_3d8c3a79e706_38 e
example : tests check_3d8c3a79e706_38 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第七条（节选）　非国有博物馆的举办者应当保障博物馆的正常运行经费。
正向行为及其限定核对
-/
def check_c585ace03d55_7 : Rule :=
  ⟨"非国有博物馆的举办者", .duty, none, "保障", "博物馆的正常运行经费"⟩
theorem rule_c585ace03d55_7 (e : Evidence) :
    review check_c585ace03d55_7 e = .fulfilled ∨ review check_c585ace03d55_7 e = .exercised ∨
      review check_c585ace03d55_7 e = .prohibited ↔ occurred check_c585ace03d55_7 e :=
  event_iff check_c585ace03d55_7 e
example : tests check_c585ace03d55_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第六条（节选）　国家重点林区经营管理单位、自然保护区管理机构，应当做好管理区域内古树名木保护相关工作，
正向行为及其限定核对
-/
def check_0a1b5ce57a17_6 : Rule :=
  ⟨"国家重点林区经营管理单位、自然保护区管理机构，", .duty, none, "做好", "管理区域内古树名木保护相关工作"⟩
theorem rule_0a1b5ce57a17_6 (e : Evidence) :
    review check_0a1b5ce57a17_6 e = .fulfilled ∨ review check_0a1b5ce57a17_6 e = .exercised ∨
      review check_0a1b5ce57a17_6 e = .prohibited ↔ occurred check_0a1b5ce57a17_6 e :=
  event_iff check_0a1b5ce57a17_6 e
example : tests check_0a1b5ce57a17_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第十三条（节选）　国家重点林区经营管理单位、自然保护区管理机构应当做好管理区域内古树名木的资源普查、补充调查工作，
正向行为及其限定核对
-/
def check_0a1b5ce57a17_13 : Rule :=
  ⟨"国家重点林区经营管理单位、自然保护区管理机构", .duty, none, "做好", "管理区域内古树名木的资源普查、补充调查工作"⟩
theorem rule_0a1b5ce57a17_13 (e : Evidence) :
    review check_0a1b5ce57a17_13 e = .fulfilled ∨ review check_0a1b5ce57a17_13 e = .exercised ∨
      review check_0a1b5ce57a17_13 e = .prohibited ↔ occurred check_0a1b5ce57a17_13 e :=
  event_iff check_0a1b5ce57a17_13 e
example : tests check_0a1b5ce57a17_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第四十二条（节选）　规范性文件备案审查工作结束后，备案审查工作机构、相关专工委应当做好相关资料的整理工作，
正向行为及其限定核对
-/
def check_cb0b626188a9_42 : Rule :=
  ⟨"规范性文件备案审查工作结束后，备案审查工作机构、相关专工委", .duty, none, "做好", "相关资料的整理工作"⟩
theorem rule_cb0b626188a9_42 (e : Evidence) :
    review check_cb0b626188a9_42 e = .fulfilled ∨ review check_cb0b626188a9_42 e = .exercised ∨
      review check_cb0b626188a9_42 e = .prohibited ↔ occurred check_cb0b626188a9_42 e :=
  event_iff check_cb0b626188a9_42 e
example : tests check_cb0b626188a9_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd5983e1e15e8
原文节选
第九条（节选）　国家机关、社会团体、企业事业单位在公务或者公共活动中，应当使用普通话和规范汉字。
正向行为及其限定核对
-/
def check_df63dd0f45c9_9 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位在公务或者公共活动中，", .duty, none, "使用", "普通话和规范汉字"⟩
theorem rule_df63dd0f45c9_9 (e : Evidence) :
    review check_df63dd0f45c9_9 e = .fulfilled ∨ review check_df63dd0f45c9_9 e = .exercised ∨
      review check_df63dd0f45c9_9 e = .prohibited ↔ occurred check_df63dd0f45c9_9 e :=
  event_iff check_df63dd0f45c9_9 e
example : tests check_df63dd0f45c9_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd5983e1e15e8
原文节选
第十条（节选）　学校及其他教育机构在教育、教学、会议、宣传及其他公共活动中，应当使用普通话和规范汉字。
正向行为及其限定核对
-/
def check_df63dd0f45c9_10 : Rule :=
  ⟨"学校及其他教育机构在教育、教学、会议、宣传及其他公共活动中，", .duty, none, "使用", "普通话和规范汉字"⟩
theorem rule_df63dd0f45c9_10 (e : Evidence) :
    review check_df63dd0f45c9_10 e = .fulfilled ∨ review check_df63dd0f45c9_10 e = .exercised ∨
      review check_df63dd0f45c9_10 e = .prohibited ↔ occurred check_df63dd0f45c9_10 e :=
  event_iff check_df63dd0f45c9_10 e
example : tests check_df63dd0f45c9_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd5983e1e15e8
原文节选
第十八条（节选）　普通话语音课教师和口语课教师应当达到一级乙等水平；
正向行为及其限定核对
-/
def check_df63dd0f45c9_18 : Rule :=
  ⟨"普通话语音课教师和口语课教师", .duty, none, "达到", "一级乙等水平"⟩
theorem rule_df63dd0f45c9_18 (e : Evidence) :
    review check_df63dd0f45c9_18 e = .fulfilled ∨ review check_df63dd0f45c9_18 e = .exercised ∨
      review check_df63dd0f45c9_18 e = .prohibited ↔ occurred check_df63dd0f45c9_18 e :=
  event_iff check_df63dd0f45c9_18 e
example : tests check_df63dd0f45c9_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第二十五条（节选）　建设占用土地，应当符合国土空间规划和土地利用年度计划，
正向行为及其限定核对
-/
def check_818527fe48c0_25 : Rule :=
  ⟨"建设占用土地，", .duty, none, "符合", "国土空间规划和土地利用年度计划"⟩
theorem rule_818527fe48c0_25 (e : Evidence) :
    review check_818527fe48c0_25 e = .fulfilled ∨ review check_818527fe48c0_25 e = .exercised ∨
      review check_818527fe48c0_25 e = .prohibited ↔ occurred check_818527fe48c0_25 e :=
  event_iff check_818527fe48c0_25 e
example : tests check_818527fe48c0_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第三十九条（节选）　占用国有农、林、牧、渔场的国有农用地的土地补偿费以及地上附着物和青苗的补偿费，可以参照当地征收集体土地的相应标准执行。
可选行为及其限定核对
-/
def check_818527fe48c0_39 : Rule :=
  ⟨"占用国有农、林、牧、渔场的国有农用地的土地补偿费以及地上附着物和青苗的补偿费，", .option, none, "参照", "当地征收集体土地的相应标准执行"⟩
theorem rule_818527fe48c0_39 (e : Evidence) :
    review check_818527fe48c0_39 e = .fulfilled ∨ review check_818527fe48c0_39 e = .exercised ∨
      review check_818527fe48c0_39 e = .prohibited ↔ occurred check_818527fe48c0_39 e :=
  event_iff check_818527fe48c0_39 e
example : tests check_818527fe48c0_39 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第五条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_cd18224d19e5_5 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_cd18224d19e5_5 (e : Evidence) :
    review check_cd18224d19e5_5 e = .fulfilled ∨ review check_cd18224d19e5_5 e = .exercised ∨
      review check_cd18224d19e5_5 e = .prohibited ↔ occurred check_cd18224d19e5_5 e :=
  event_iff check_cd18224d19e5_5 e
example : tests check_cd18224d19e5_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第六条（节选）　地方立法应当体现人民意志，
正向行为及其限定核对
-/
def check_cd18224d19e5_6 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民意志"⟩
theorem rule_cd18224d19e5_6 (e : Evidence) :
    review check_cd18224d19e5_6 e = .fulfilled ∨ review check_cd18224d19e5_6 e = .exercised ∨
      review check_cd18224d19e5_6 e = .prohibited ↔ occurred check_cd18224d19e5_6 e :=
  event_iff check_cd18224d19e5_6 e
example : tests check_cd18224d19e5_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第九条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_cd18224d19e5_9 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_cd18224d19e5_9 (e : Evidence) :
    review check_cd18224d19e5_9 e = .fulfilled ∨ review check_cd18224d19e5_9 e = .exercised ∨
      review check_cd18224d19e5_9 e = .prohibited ↔ occurred check_cd18224d19e5_9 e :=
  event_iff check_cd18224d19e5_9 e
example : tests check_cd18224d19e5_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第七十二条（节选）　法规草案有关内容与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_cd18224d19e5_72 : Rule :=
  ⟨"法规草案有关内容与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_cd18224d19e5_72 (e : Evidence) :
    review check_cd18224d19e5_72 e = .fulfilled ∨ review check_cd18224d19e5_72 e = .exercised ∨
      review check_cd18224d19e5_72 e = .prohibited ↔ occurred check_cd18224d19e5_72 e :=
  event_iff check_cd18224d19e5_72 e
example : tests check_cd18224d19e5_72 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第八条（节选）　地方铁路建设用地规划应当纳入土地利用总体规划。
正向行为及其限定核对
-/
def check_3e23d8a78fae_8 : Rule :=
  ⟨"地方铁路建设用地规划", .duty, none, "纳入", "土地利用总体规划"⟩
theorem rule_3e23d8a78fae_8 (e : Evidence) :
    review check_3e23d8a78fae_8 e = .fulfilled ∨ review check_3e23d8a78fae_8 e = .exercised ∨
      review check_3e23d8a78fae_8 e = .prohibited ↔ occurred check_3e23d8a78fae_8 e :=
  event_iff check_3e23d8a78fae_8 e
example : tests check_3e23d8a78fae_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第二十五条（节选）　乡规划、村庄规划应当尊重村民意愿，
正向行为及其限定核对
-/
def check_65f2c8c814b3_25 : Rule :=
  ⟨"乡规划、村庄规划", .duty, none, "尊重", "村民意愿"⟩
theorem rule_65f2c8c814b3_25 (e : Evidence) :
    review check_65f2c8c814b3_25 e = .fulfilled ∨ review check_65f2c8c814b3_25 e = .exercised ∨
      review check_65f2c8c814b3_25 e = .prohibited ↔ occurred check_65f2c8c814b3_25 e :=
  event_iff check_65f2c8c814b3_25 e
example : tests check_65f2c8c814b3_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第十五条（节选）　责任人应当保证责任区符合国家或者本地城市容貌标准、城市环境卫生标准，
正向行为及其限定核对
-/
def check_fc175734a1ee_15 : Rule :=
  ⟨"责任人", .duty, none, "保证", "责任区符合国家或者本地城市容貌标准、城市环境卫生标准"⟩
theorem rule_fc175734a1ee_15 (e : Evidence) :
    review check_fc175734a1ee_15 e = .fulfilled ∨ review check_fc175734a1ee_15 e = .exercised ∨
      review check_fc175734a1ee_15 e = .prohibited ↔ occurred check_fc175734a1ee_15 e :=
  event_iff check_fc175734a1ee_15 e
example : tests check_fc175734a1ee_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第十七条（节选）　城市中不得新建架空管线设施，
禁止行为与对象同案核对
-/
def check_fc175734a1ee_17 : Rule :=
  ⟨"城市中", .ban, none, "新建", "架空管线设施"⟩
theorem rule_fc175734a1ee_17 (e : Evidence) :
    review check_fc175734a1ee_17 e = .fulfilled ∨ review check_fc175734a1ee_17 e = .exercised ∨
      review check_fc175734a1ee_17 e = .prohibited ↔ occurred check_fc175734a1ee_17 e :=
  event_iff check_fc175734a1ee_17 e
example : tests check_fc175734a1ee_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第三十七条（节选）　车辆清洗维修、废品收购等行业的经营者，应当保持经营场所周边环境卫生、整洁，
正向行为及其限定核对
-/
def check_fc175734a1ee_37 : Rule :=
  ⟨"车辆清洗维修、废品收购等行业的经营者，", .duty, none, "保持", "经营场所周边环境卫生、整洁"⟩
theorem rule_fc175734a1ee_37 (e : Evidence) :
    review check_fc175734a1ee_37 e = .fulfilled ∨ review check_fc175734a1ee_37 e = .exercised ∨
      review check_fc175734a1ee_37 e = .prohibited ↔ occurred check_fc175734a1ee_37 e :=
  event_iff check_fc175734a1ee_37 e
example : tests check_fc175734a1ee_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文节选
第十九条（节选）　房屋出租、转让等交易行为均应当纳入房地产市场管理。
正向行为及其限定核对
-/
def check_3c433f1e91c9_19 : Rule :=
  ⟨"房屋出租、转让等交易行为均", .duty, none, "纳入", "房地产市场管理"⟩
theorem rule_3c433f1e91c9_19 (e : Evidence) :
    review check_3c433f1e91c9_19 e = .fulfilled ∨ review check_3c433f1e91c9_19 e = .exercised ∨
      review check_3c433f1e91c9_19 e = .prohibited ↔ occurred check_3c433f1e91c9_19 e :=
  event_iff check_3c433f1e91c9_19 e
example : tests check_3c433f1e91c9_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第五十二条（节选）　各级人民政府及有关部门、人民法院、人民检察院、新闻媒体等，应当加强法治宣传，
正向行为及其限定核对
-/
def check_7e9aa5386f95_52 : Rule :=
  ⟨"各级人民政府及有关部门、人民法院、人民检察院、新闻媒体等，", .duty, none, "加强", "法治宣传"⟩
theorem rule_7e9aa5386f95_52 (e : Evidence) :
    review check_7e9aa5386f95_52 e = .fulfilled ∨ review check_7e9aa5386f95_52 e = .exercised ∨
      review check_7e9aa5386f95_52 e = .prohibited ↔ occurred check_7e9aa5386f95_52 e :=
  event_iff check_7e9aa5386f95_52 e
example : tests check_7e9aa5386f95_52 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第九条（节选）　学前教育机构布局专项规划应当体现本行政区域内儿童的数量分布、流动趋势、保育和教育的需求等情况，
正向行为及其限定核对
-/
def check_fa9cb7ce2361_9 : Rule :=
  ⟨"学前教育机构布局专项规划", .duty, none, "体现", "本行政区域内儿童的数量分布、流动趋势、保育和教育的需求等情况"⟩
theorem rule_fa9cb7ce2361_9 (e : Evidence) :
    review check_fa9cb7ce2361_9 e = .fulfilled ∨ review check_fa9cb7ce2361_9 e = .exercised ∨
      review check_fa9cb7ce2361_9 e = .prohibited ↔ occurred check_fa9cb7ce2361_9 e :=
  event_iff check_fa9cb7ce2361_9 e
example : tests check_fa9cb7ce2361_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第四条（节选）　本省各级国家机关、各政党、部队、社会团体、企业事业单位、城乡基层群众自治组织必须尊重代表的权利，
正向行为及其限定核对
-/
def check_1ff4c66268bc_4 : Rule :=
  ⟨"本省各级国家机关、各政党、部队、社会团体、企业事业单位、城乡基层群众自治组织", .duty, none, "尊重", "代表的权利"⟩
theorem rule_1ff4c66268bc_4 (e : Evidence) :
    review check_1ff4c66268bc_4 e = .fulfilled ∨ review check_1ff4c66268bc_4 e = .exercised ∨
      review check_1ff4c66268bc_4 e = .prohibited ↔ occurred check_1ff4c66268bc_4 e :=
  event_iff check_1ff4c66268bc_4 e
example : tests check_1ff4c66268bc_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第十条（节选）　各级人民政府对安置归侨的农场等企业给予扶持，任何组织或者个人不得侵占其使用的土地、草原、水面，
禁止行为与对象同案核对
-/
def check_76896c41a232_10 : Rule :=
  ⟨"各级人民政府对安置归侨的农场等企业给予扶持，任何组织或者个人", .ban, none, "侵占", "其使用的土地、草原、水面"⟩
theorem rule_76896c41a232_10 (e : Evidence) :
    review check_76896c41a232_10 e = .fulfilled ∨ review check_76896c41a232_10 e = .exercised ∨
      review check_76896c41a232_10 e = .prohibited ↔ occurred check_76896c41a232_10 e :=
  event_iff check_76896c41a232_10 e
example : tests check_76896c41a232_10 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《吉林省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2ef56099
原文节选
第二十条（节选）　省、辖有自治县的市人民政府应当帮助民族自治地方加强教师队伍建设。
正向行为及其限定核对
-/
def check_a412bed22c86_20 : Rule :=
  ⟨"省、辖有自治县的市人民政府", .duty, none, "帮助", "民族自治地方加强教师队伍建设"⟩
theorem rule_a412bed22c86_20 (e : Evidence) :
    review check_a412bed22c86_20 e = .fulfilled ∨ review check_a412bed22c86_20 e = .exercised ∨
      review check_a412bed22c86_20 e = .prohibited ↔ occurred check_a412bed22c86_20 e :=
  event_iff check_a412bed22c86_20 e
example : tests check_a412bed22c86_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第十九条（节选）　矿（场）长必须具备矿山安全专业知识，
正向行为及其限定核对
-/
def check_6661b50fcd3a_19 : Rule :=
  ⟨"矿（场）长", .duty, none, "具备", "矿山安全专业知识"⟩
theorem rule_6661b50fcd3a_19 (e : Evidence) :
    review check_6661b50fcd3a_19 e = .fulfilled ∨ review check_6661b50fcd3a_19 e = .exercised ∨
      review check_6661b50fcd3a_19 e = .prohibited ↔ occurred check_6661b50fcd3a_19 e :=
  event_iff check_6661b50fcd3a_19 e
example : tests check_6661b50fcd3a_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第二十四条（节选）　矿山企业和个体采矿者在与劳动者签订的劳动合同中，必须依法明确规定合同当事人双方在安全生产方面的权利、义务以及用工方提供的劳动保护用品和劳动条件。
正向行为及其限定核对
-/
def check_6661b50fcd3a_24 : Rule :=
  ⟨"矿山企业和个体采矿者在与劳动者签订的劳动合同中，", .duty, (some "依法"), "明确", "规定合同当事人双方在安全生产方面的权利、义务以及用工方提供的劳动保护用品和劳动条件"⟩
theorem rule_6661b50fcd3a_24 (e : Evidence) :
    review check_6661b50fcd3a_24 e = .fulfilled ∨ review check_6661b50fcd3a_24 e = .exercised ∨
      review check_6661b50fcd3a_24 e = .prohibited ↔ occurred check_6661b50fcd3a_24 e :=
  event_iff check_6661b50fcd3a_24 e
example : tests check_6661b50fcd3a_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第十六条（节选）　机动车上道路行驶应当符合环保标准，
正向行为及其限定核对
-/
def check_cf489207f45e_16 : Rule :=
  ⟨"机动车上道路行驶", .duty, none, "符合", "环保标准"⟩
theorem rule_cf489207f45e_16 (e : Evidence) :
    review check_cf489207f45e_16 e = .fulfilled ∨ review check_cf489207f45e_16 e = .exercised ∨
      review check_cf489207f45e_16 e = .prohibited ↔ occurred check_cf489207f45e_16 e :=
  event_iff check_cf489207f45e_16 e
example : tests check_cf489207f45e_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第二十四条（节选）　捐赠人在签订遗赠协议时可以确定监督人，
可选行为及其限定核对
-/
def check_5fa4f7e55716_24 : Rule :=
  ⟨"捐赠人在签订遗赠协议时", .option, none, "确定", "监督人"⟩
theorem rule_5fa4f7e55716_24 (e : Evidence) :
    review check_5fa4f7e55716_24 e = .fulfilled ∨ review check_5fa4f7e55716_24 e = .exercised ∨
      review check_5fa4f7e55716_24 e = .prohibited ↔ occurred check_5fa4f7e55716_24 e :=
  event_iff check_5fa4f7e55716_24 e
example : tests check_5fa4f7e55716_24 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第十七条（节选）　少数民族流动人员应当服从当地有关部门的依法管理。
正向行为及其限定核对
-/
def check_510bd08061f5_17 : Rule :=
  ⟨"少数民族流动人员", .duty, none, "服从", "当地有关部门的依法管理"⟩
theorem rule_510bd08061f5_17 (e : Evidence) :
    review check_510bd08061f5_17 e = .fulfilled ∨ review check_510bd08061f5_17 e = .exercised ∨
      review check_510bd08061f5_17 e = .prohibited ↔ occurred check_510bd08061f5_17 e :=
  event_iff check_510bd08061f5_17 e
example : tests check_510bd08061f5_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第七十一条（节选）　经营者应当做好日常维护和保养工作，
正向行为及其限定核对
-/
def check_919056f00d1e_71 : Rule :=
  ⟨"经营者", .duty, none, "做好", "日常维护和保养工作"⟩
theorem rule_919056f00d1e_71 (e : Evidence) :
    review check_919056f00d1e_71 e = .fulfilled ∨ review check_919056f00d1e_71 e = .exercised ∨
      review check_919056f00d1e_71 e = .prohibited ↔ occurred check_919056f00d1e_71 e :=
  event_iff check_919056f00d1e_71 e
example : tests check_919056f00d1e_71 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第十八条（节选）　抚育采伐必须严格执行《森林抚育采伐规程》，
正向行为及其限定核对
-/
def check_bed2be018281_18 : Rule :=
  ⟨"抚育采伐", .duty, (some "严格"), "执行", "《森林抚育采伐规程》"⟩
theorem rule_bed2be018281_18 (e : Evidence) :
    review check_bed2be018281_18 e = .fulfilled ∨ review check_bed2be018281_18 e = .exercised ∨
      review check_bed2be018281_18 e = .prohibited ↔ occurred check_bed2be018281_18 e :=
  event_iff check_bed2be018281_18 e
example : tests check_bed2be018281_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第二十八条（节选）　村卫生所应当承担母婴保健工作，
正向行为及其限定核对
-/
def check_ef929c25537b_28 : Rule :=
  ⟨"村卫生所", .duty, none, "承担", "母婴保健工作"⟩
theorem rule_ef929c25537b_28 (e : Evidence) :
    review check_ef929c25537b_28 e = .fulfilled ∨ review check_ef929c25537b_28 e = .exercised ∨
      review check_ef929c25537b_28 e = .prohibited ↔ occurred check_ef929c25537b_28 e :=
  event_iff check_ef929c25537b_28 e
example : tests check_ef929c25537b_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第四十七条（节选）　各级人民政府应当保障各族群众平等参与本地各项事务，
正向行为及其限定核对
-/
def check_a981f432ac65_47 : Rule :=
  ⟨"各级人民政府", .duty, none, "保障", "各族群众平等参与本地各项事务"⟩
theorem rule_a981f432ac65_47 (e : Evidence) :
    review check_a981f432ac65_47 e = .fulfilled ∨ review check_a981f432ac65_47 e = .exercised ∨
      review check_a981f432ac65_47 e = .prohibited ↔ occurred check_a981f432ac65_47 e :=
  event_iff check_a981f432ac65_47 e
example : tests check_a981f432ac65_47 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708
原文节选
第八条（节选）　禁止侵占气象探测场地、气象无线电专用频道和信道以及擅自移动气象探测仪器、设施、标志。
禁止行为与对象同案核对
-/
def check_9f629c603d43_8 : Rule :=
  ⟨"", .ban, none, "侵占", "气象探测场地、气象无线电专用频道和信道以及擅自移动气象探测仪器、设施、标志"⟩
theorem rule_9f629c603d43_8 (e : Evidence) :
    review check_9f629c603d43_8 e = .fulfilled ∨ review check_9f629c603d43_8 e = .exercised ∨
      review check_9f629c603d43_8 e = .prohibited ↔ occurred check_9f629c603d43_8 e :=
  event_iff check_9f629c603d43_8 e
example : tests check_9f629c603d43_8 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《吉林省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708
原文节选
第十六条（节选）　省、市、县电视台和广播电台（站）及省人民政府指定的报纸，应当安排专门的时间或者版面，
正向行为及其限定核对
-/
def check_9f629c603d43_16 : Rule :=
  ⟨"省、市、县电视台和广播电台（站）及省人民政府指定的报纸，", .duty, none, "安排", "专门的时间或者版面"⟩
theorem rule_9f629c603d43_16 (e : Evidence) :
    review check_9f629c603d43_16 e = .fulfilled ∨ review check_9f629c603d43_16 e = .exercised ∨
      review check_9f629c603d43_16 e = .prohibited ↔ occurred check_9f629c603d43_16 e :=
  event_iff check_9f629c603d43_16 e
example : tests check_9f629c603d43_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第四十二条（节选）　县级人民政府、有关部门应当组织居民委员会、村民委员会和相关单位确定专职或者兼职人员，
正向行为及其限定核对
-/
def check_fa80754e2ce7_42 : Rule :=
  ⟨"县级人民政府、有关部门", .duty, none, "组织", "居民委员会、村民委员会和相关单位确定专职或者兼职人员"⟩
theorem rule_fa80754e2ce7_42 (e : Evidence) :
    review check_fa80754e2ce7_42 e = .fulfilled ∨ review check_fa80754e2ce7_42 e = .exercised ∨
      review check_fa80754e2ce7_42 e = .prohibited ↔ occurred check_fa80754e2ce7_42 e :=
  event_iff check_fa80754e2ce7_42 e
example : tests check_fa80754e2ce7_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第二十六条（节选）　无法避让的，应当提高防治标准，
正向行为及其限定核对
-/
def check_090c60e210c8_26 : Rule :=
  ⟨"无法避让的，", .duty, none, "提高", "防治标准"⟩
theorem rule_090c60e210c8_26 (e : Evidence) :
    review check_090c60e210c8_26 e = .fulfilled ∨ review check_090c60e210c8_26 e = .exercised ∨
      review check_090c60e210c8_26 e = .prohibited ↔ occurred check_090c60e210c8_26 e :=
  event_iff check_090c60e210c8_26 e
example : tests check_090c60e210c8_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文节选
第八条（节选）　水文站网建设应当实行统一规划，
正向行为及其限定核对
-/
def check_fdf66984b7a3_8 : Rule :=
  ⟨"水文站网建设", .duty, none, "实行", "统一规划"⟩
theorem rule_fdf66984b7a3_8 (e : Evidence) :
    review check_fdf66984b7a3_8 e = .fulfilled ∨ review check_fdf66984b7a3_8 e = .exercised ∨
      review check_fdf66984b7a3_8 e = .prohibited ↔ occurred check_fdf66984b7a3_8 e :=
  event_iff check_fdf66984b7a3_8 e
example : tests check_fdf66984b7a3_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文节选
第九条（节选）　经省人民政府规划建设的水文工程及设施，其建设、运行、维护经费应当列入同级财政预算。
正向行为及其限定核对
-/
def check_fdf66984b7a3_9 : Rule :=
  ⟨"经省人民政府规划建设的水文工程及设施，其建设、运行、维护经费", .duty, none, "列入", "同级财政预算"⟩
theorem rule_fdf66984b7a3_9 (e : Evidence) :
    review check_fdf66984b7a3_9 e = .fulfilled ∨ review check_fdf66984b7a3_9 e = .exercised ∨
      review check_fdf66984b7a3_9 e = .prohibited ↔ occurred check_fdf66984b7a3_9 e :=
  event_iff check_fdf66984b7a3_9 e
example : tests check_fdf66984b7a3_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第八条（节选）　水能资源开发利用规划应当服从流域综合规划、区域综合规划，
正向行为及其限定核对
-/
def check_a85a2dc4d327_8 : Rule :=
  ⟨"水能资源开发利用规划", .duty, none, "服从", "流域综合规划、区域综合规划"⟩
theorem rule_a85a2dc4d327_8 (e : Evidence) :
    review check_a85a2dc4d327_8 e = .fulfilled ∨ review check_a85a2dc4d327_8 e = .exercised ∨
      review check_a85a2dc4d327_8 e = .prohibited ↔ occurred check_a85a2dc4d327_8 e :=
  event_iff check_a85a2dc4d327_8 e
example : tests check_a85a2dc4d327_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第十二条（节选）　开发利用水能资源，应当依法取得水能资源开发利用权。
正向行为及其限定核对
-/
def check_a85a2dc4d327_12 : Rule :=
  ⟨"开发利用水能资源，", .duty, (some "依法"), "取得", "水能资源开发利用权"⟩
theorem rule_a85a2dc4d327_12 (e : Evidence) :
    review check_a85a2dc4d327_12 e = .fulfilled ∨ review check_a85a2dc4d327_12 e = .exercised ∨
      review check_a85a2dc4d327_12 e = .prohibited ↔ occurred check_a85a2dc4d327_12 e :=
  event_iff check_a85a2dc4d327_12 e
example : tests check_a85a2dc4d327_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第二十七条（节选）　开发利用水能资源应当保证河流的生态流量，
正向行为及其限定核对
-/
def check_a85a2dc4d327_27 : Rule :=
  ⟨"开发利用水能资源", .duty, none, "保证", "河流的生态流量"⟩
theorem rule_a85a2dc4d327_27 (e : Evidence) :
    review check_a85a2dc4d327_27 e = .fulfilled ∨ review check_a85a2dc4d327_27 e = .exercised ∨
      review check_a85a2dc4d327_27 e = .prohibited ↔ occurred check_a85a2dc4d327_27 e :=
  event_iff check_a85a2dc4d327_27 e
example : tests check_a85a2dc4d327_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第九条（节选）　国家和省对于通航水域的水路运输经营活动，规定采用标准船型的，经营者应当采用标准船型。
正向行为及其限定核对
-/
def check_b768892dad70_9 : Rule :=
  ⟨"国家和省对于通航水域的水路运输经营活动，规定采用标准船型的，经营者", .duty, none, "采用", "标准船型"⟩
theorem rule_b768892dad70_9 (e : Evidence) :
    review check_b768892dad70_9 e = .fulfilled ∨ review check_b768892dad70_9 e = .exercised ∨
      review check_b768892dad70_9 e = .prohibited ↔ occurred check_b768892dad70_9 e :=
  event_iff check_b768892dad70_9 e
example : tests check_b768892dad70_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第十九条（节选）　省人民政府应当保证航道建设和养护资金的投入，
正向行为及其限定核对
-/
def check_b768892dad70_19 : Rule :=
  ⟨"省人民政府", .duty, none, "保证", "航道建设和养护资金的投入"⟩
theorem rule_b768892dad70_19 (e : Evidence) :
    review check_b768892dad70_19 e = .fulfilled ∨ review check_b768892dad70_19 e = .exercised ∨
      review check_b768892dad70_19 e = .prohibited ↔ occurred check_b768892dad70_19 e :=
  event_iff check_b768892dad70_19 e
example : tests check_b768892dad70_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第二十二条（节选）　修建与通航有关的设施或者治理河道、引水灌溉，必须符合国家规定的通航标准和技术要求，
正向行为及其限定核对
-/
def check_b768892dad70_22 : Rule :=
  ⟨"修建与通航有关的设施或者治理河道、引水灌溉，", .duty, none, "符合", "国家规定的通航标准和技术要求"⟩
theorem rule_b768892dad70_22 (e : Evidence) :
    review check_b768892dad70_22 e = .fulfilled ∨ review check_b768892dad70_22 e = .exercised ∨
      review check_b768892dad70_22 e = .prohibited ↔ occurred check_b768892dad70_22 e :=
  event_iff check_b768892dad70_22 e
example : tests check_b768892dad70_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第二十三条（节选）　在通航河段或其上游兴建水利工程控制或者引走水源，建设单位应当保证航道和船闸所需通航流量。
正向行为及其限定核对
-/
def check_b768892dad70_23 : Rule :=
  ⟨"在通航河段或其上游兴建水利工程控制或者引走水源，建设单位", .duty, none, "保证", "航道和船闸所需通航流量"⟩
theorem rule_b768892dad70_23 (e : Evidence) :
    review check_b768892dad70_23 e = .fulfilled ∨ review check_b768892dad70_23 e = .exercised ∨
      review check_b768892dad70_23 e = .prohibited ↔ occurred check_b768892dad70_23 e :=
  event_iff check_b768892dad70_23 e
example : tests check_b768892dad70_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第二十六条（节选）　船舶所有人或者经营人应当加强对船舶的安全管理，
正向行为及其限定核对
-/
def check_b768892dad70_26 : Rule :=
  ⟨"船舶所有人或者经营人", .duty, none, "加强", "对船舶的安全管理"⟩
theorem rule_b768892dad70_26 (e : Evidence) :
    review check_b768892dad70_26 e = .fulfilled ∨ review check_b768892dad70_26 e = .exercised ∨
      review check_b768892dad70_26 e = .prohibited ↔ occurred check_b768892dad70_26 e :=
  event_iff check_b768892dad70_26 e
example : tests check_b768892dad70_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第三十六条（节选）　设计、制造、维修船舶和水上浮动设施的单位，应当具备相应的技术条件。
正向行为及其限定核对
-/
def check_b768892dad70_36 : Rule :=
  ⟨"设计、制造、维修船舶和水上浮动设施的单位，", .duty, none, "具备", "相应的技术条件"⟩
theorem rule_b768892dad70_36 (e : Evidence) :
    review check_b768892dad70_36 e = .fulfilled ∨ review check_b768892dad70_36 e = .exercised ∨
      review check_b768892dad70_36 e = .prohibited ↔ occurred check_b768892dad70_36 e :=
  event_iff check_b768892dad70_36 e
example : tests check_b768892dad70_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第二十条（节选）　河道的开发与利用以及在河道管理范围内进行建设，应当服从河道的治理保护规划，
正向行为及其限定核对
-/
def check_01dab53e3469_20 : Rule :=
  ⟨"河道的开发与利用以及在河道管理范围内进行建设，", .duty, none, "服从", "河道的治理保护规划"⟩
theorem rule_01dab53e3469_20 (e : Evidence) :
    review check_01dab53e3469_20 e = .fulfilled ∨ review check_01dab53e3469_20 e = .exercised ∨
      review check_01dab53e3469_20 e = .prohibited ↔ occurred check_01dab53e3469_20 e :=
  event_iff check_01dab53e3469_20 e
example : tests check_01dab53e3469_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第四条（节选）　从事测绘地理信息活动，应当使用国家规定的测绘基准和测绘系统，
正向行为及其限定核对
-/
def check_6d08c8f9923f_4 : Rule :=
  ⟨"从事测绘地理信息活动，", .duty, none, "使用", "国家规定的测绘基准和测绘系统"⟩
theorem rule_6d08c8f9923f_4 (e : Evidence) :
    review check_6d08c8f9923f_4 e = .fulfilled ∨ review check_6d08c8f9923f_4 e = .exercised ∨
      review check_6d08c8f9923f_4 e = .prohibited ↔ occurred check_6d08c8f9923f_4 e :=
  event_iff check_6d08c8f9923f_4 e
example : tests check_6d08c8f9923f_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第二十条（节选）　测绘单位不得超越测绘资质等级许可的业务范围从事地理信息测绘活动，
禁止行为与对象同案核对
-/
def check_6d08c8f9923f_20 : Rule :=
  ⟨"测绘单位", .ban, none, "超越", "测绘资质等级许可的业务范围从事地理信息测绘活动"⟩
theorem rule_6d08c8f9923f_20 (e : Evidence) :
    review check_6d08c8f9923f_20 e = .fulfilled ∨ review check_6d08c8f9923f_20 e = .exercised ∨
      review check_6d08c8f9923f_20 e = .prohibited ↔ occurred check_6d08c8f9923f_20 e :=
  event_iff check_6d08c8f9923f_20 e
example : tests check_6d08c8f9923f_20 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第二十一条（节选）　从事测绘地理信息监理的单位应当依法取得国务院测绘地理信息主管部门或者省人民政府测绘地理信息主管部门核发的测绘资质证书。
正向行为及其限定核对
-/
def check_6d08c8f9923f_21 : Rule :=
  ⟨"从事测绘地理信息监理的单位", .duty, (some "依法"), "取得", "国务院测绘地理信息主管部门或者省人民政府测绘地理信息主管部门核发的测绘资质证书"⟩
theorem rule_6d08c8f9923f_21 (e : Evidence) :
    review check_6d08c8f9923f_21 e = .fulfilled ∨ review check_6d08c8f9923f_21 e = .exercised ∨
      review check_6d08c8f9923f_21 e = .prohibited ↔ occurred check_6d08c8f9923f_21 e :=
  event_iff check_6d08c8f9923f_21 e
example : tests check_6d08c8f9923f_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第四条（节选）　消费者合法权益的保护应当实行国家保护、社会监督、行业规范和经营者自律相结合的原则。
正向行为及其限定核对
-/
def check_e9cd50e8c94a_4 : Rule :=
  ⟨"消费者合法权益的保护", .duty, none, "实行", "国家保护、社会监督、行业规范和经营者自律相结合的原则"⟩
theorem rule_e9cd50e8c94a_4 (e : Evidence) :
    review check_e9cd50e8c94a_4 e = .fulfilled ∨ review check_e9cd50e8c94a_4 e = .exercised ∨
      review check_e9cd50e8c94a_4 e = .prohibited ↔ occurred check_e9cd50e8c94a_4 e :=
  event_iff check_e9cd50e8c94a_4 e
example : tests check_e9cd50e8c94a_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文节选
第十一条（节选）　承担燃气工程勘察设计、施工安装和工程监理的单位，必须具有相应的资质条件。
正向行为及其限定核对
-/
def check_9211ee88d043_11 : Rule :=
  ⟨"承担燃气工程勘察设计、施工安装和工程监理的单位，", .duty, none, "具有", "相应的资质条件"⟩
theorem rule_9211ee88d043_11 (e : Evidence) :
    review check_9211ee88d043_11 e = .fulfilled ∨ review check_9211ee88d043_11 e = .exercised ∨
      review check_9211ee88d043_11 e = .prohibited ↔ occurred check_9211ee88d043_11 e :=
  event_iff check_9211ee88d043_11 e
example : tests check_9211ee88d043_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第三条（节选）　物业管理应当纳入社区治理体系，
正向行为及其限定核对
-/
def check_98bb4f2a7df6_3 : Rule :=
  ⟨"物业管理", .duty, none, "纳入", "社区治理体系"⟩
theorem rule_98bb4f2a7df6_3 (e : Evidence) :
    review check_98bb4f2a7df6_3 e = .fulfilled ∨ review check_98bb4f2a7df6_3 e = .exercised ∨
      review check_98bb4f2a7df6_3 e = .prohibited ↔ occurred check_98bb4f2a7df6_3 e :=
  event_iff check_98bb4f2a7df6_3 e
example : tests check_98bb4f2a7df6_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第七十五条（节选）　接受委托提供物业服务的企业应当具有独立法人资格，
正向行为及其限定核对
-/
def check_98bb4f2a7df6_75 : Rule :=
  ⟨"接受委托提供物业服务的企业", .duty, none, "具有", "独立法人资格"⟩
theorem rule_98bb4f2a7df6_75 (e : Evidence) :
    review check_98bb4f2a7df6_75 e = .fulfilled ∨ review check_98bb4f2a7df6_75 e = .exercised ∨
      review check_98bb4f2a7df6_75 e = .prohibited ↔ occurred check_98bb4f2a7df6_75 e :=
  event_iff check_98bb4f2a7df6_75 e
example : tests check_98bb4f2a7df6_75 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第三十五条（节选）　集中式供水单位、二次供水单位和涉水产品生产企业不得拒绝检查或者隐瞒相关信息。
禁止行为与对象同案核对
-/
def check_b95ea75c776f_35 : Rule :=
  ⟨"集中式供水单位、二次供水单位和涉水产品生产企业", .ban, none, "拒绝", "检查或者隐瞒相关信息"⟩
theorem rule_b95ea75c776f_35 (e : Evidence) :
    review check_b95ea75c776f_35 e = .fulfilled ∨ review check_b95ea75c776f_35 e = .exercised ∨
      review check_b95ea75c776f_35 e = .prohibited ↔ occurred check_b95ea75c776f_35 e :=
  event_iff check_b95ea75c776f_35 e
example : tests check_b95ea75c776f_35 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第七条（节选）　电力企业、其他电力设施所有人或者管理人应当依法履行电力设施保护的责任，
正向行为及其限定核对
-/
def check_d70b7ebaa6e2_7 : Rule :=
  ⟨"电力企业、其他电力设施所有人或者管理人", .duty, (some "依法"), "履行", "电力设施保护的责任"⟩
theorem rule_d70b7ebaa6e2_7 (e : Evidence) :
    review check_d70b7ebaa6e2_7 e = .fulfilled ∨ review check_d70b7ebaa6e2_7 e = .exercised ∨
      review check_d70b7ebaa6e2_7 e = .prohibited ↔ occurred check_d70b7ebaa6e2_7 e :=
  event_iff check_d70b7ebaa6e2_7 e
example : tests check_d70b7ebaa6e2_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第十一条（节选）　自治州、自治县和民族乡应当使用国家通用语言文字和当地少数民族语言文字开展禁毒宣传，
正向行为及其限定核对
-/
def check_d544f69c1a05_11 : Rule :=
  ⟨"自治州、自治县和民族乡", .duty, none, "使用", "国家通用语言文字和当地少数民族语言文字开展禁毒宣传"⟩
theorem rule_d544f69c1a05_11 (e : Evidence) :
    review check_d544f69c1a05_11 e = .fulfilled ∨ review check_d544f69c1a05_11 e = .exercised ∨
      review check_d544f69c1a05_11 e = .prohibited ↔ occurred check_d544f69c1a05_11 e :=
  event_iff check_d544f69c1a05_11 e
example : tests check_d544f69c1a05_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第九条（节选）　全社会都应当尊重劳动、尊重知识、尊重人才、尊重创造，
正向行为及其限定核对
-/
def check_513a1b55672b_9 : Rule :=
  ⟨"全社会都", .duty, none, "尊重", "劳动、尊重知识、尊重人才、尊重创造"⟩
theorem rule_513a1b55672b_9 (e : Evidence) :
    review check_513a1b55672b_9 e = .fulfilled ∨ review check_513a1b55672b_9 e = .exercised ∨
      review check_513a1b55672b_9 e = .prohibited ↔ occurred check_513a1b55672b_9 e :=
  event_iff check_513a1b55672b_9 e
example : tests check_513a1b55672b_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第十四条（节选）　销售粮食应当严格执行国家粮食质量等有关标准，
正向行为及其限定核对
-/
def check_48e77c1b2f4f_14 : Rule :=
  ⟨"销售粮食", .duty, (some "严格"), "执行", "国家粮食质量等有关标准"⟩
theorem rule_48e77c1b2f4f_14 (e : Evidence) :
    review check_48e77c1b2f4f_14 e = .fulfilled ∨ review check_48e77c1b2f4f_14 e = .exercised ∨
      review check_48e77c1b2f4f_14 e = .prohibited ↔ occurred check_48e77c1b2f4f_14 e :=
  event_iff check_48e77c1b2f4f_14 e
example : tests check_48e77c1b2f4f_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第二十五条（节选）　任何组织和个人不得阻碍红十字会工作人员依法履行救援、救助、救护职责，
禁止行为与对象同案核对
-/
def check_bdbe34b4f9a2_25 : Rule :=
  ⟨"任何组织和个人", .ban, none, "阻碍", "红十字会工作人员依法履行救援、救助、救护职责"⟩
theorem rule_bdbe34b4f9a2_25 (e : Evidence) :
    review check_bdbe34b4f9a2_25 e = .fulfilled ∨ review check_bdbe34b4f9a2_25 e = .exercised ∨
      review check_bdbe34b4f9a2_25 e = .prohibited ↔ occurred check_bdbe34b4f9a2_25 e :=
  event_iff check_bdbe34b4f9a2_25 e
example : tests check_bdbe34b4f9a2_25 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第十五条（节选）　各部门、各单位应当提高造林绿化的科技含量，
正向行为及其限定核对
-/
def check_7d0bac280339_15 : Rule :=
  ⟨"各部门、各单位", .duty, none, "提高", "造林绿化的科技含量"⟩
theorem rule_7d0bac280339_15 (e : Evidence) :
    review check_7d0bac280339_15 e = .fulfilled ∨ review check_7d0bac280339_15 e = .exercised ∨
      review check_7d0bac280339_15 e = .prohibited ↔ occurred check_7d0bac280339_15 e :=
  event_iff check_7d0bac280339_15 e
example : tests check_7d0bac280339_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第十条（节选）　赡养人和扶养人应当尊重老年人选择的养老方式。
正向行为及其限定核对
-/
def check_d20e77ef9e0b_10 : Rule :=
  ⟨"赡养人和扶养人", .duty, none, "尊重", "老年人选择的养老方式"⟩
theorem rule_d20e77ef9e0b_10 (e : Evidence) :
    review check_d20e77ef9e0b_10 e = .fulfilled ∨ review check_d20e77ef9e0b_10 e = .exercised ∨
      review check_d20e77ef9e0b_10 e = .prohibited ↔ occurred check_d20e77ef9e0b_10 e :=
  event_iff check_d20e77ef9e0b_10 e
example : tests check_d20e77ef9e0b_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文节选
第十九条（节选）　以土地承包经营权入股形式成立的农民专业合作社，应当承担相应的耕地养护责任和义务。
正向行为及其限定核对
-/
def check_aed8d7f8c4bc_19 : Rule :=
  ⟨"以土地承包经营权入股形式成立的农民专业合作社，", .duty, none, "承担", "相应的耕地养护责任和义务"⟩
theorem rule_aed8d7f8c4bc_19 (e : Evidence) :
    review check_aed8d7f8c4bc_19 e = .fulfilled ∨ review check_aed8d7f8c4bc_19 e = .exercised ∨
      review check_aed8d7f8c4bc_19 e = .prohibited ↔ occurred check_aed8d7f8c4bc_19 e :=
  event_iff check_aed8d7f8c4bc_19 e
example : tests check_aed8d7f8c4bc_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第十七条（节选）　用水户应当安装经检定合格的计量设施，
正向行为及其限定核对
-/
def check_79cf5b887d7a_17 : Rule :=
  ⟨"用水户", .duty, none, "安装", "经检定合格的计量设施"⟩
theorem rule_79cf5b887d7a_17 (e : Evidence) :
    review check_79cf5b887d7a_17 e = .fulfilled ∨ review check_79cf5b887d7a_17 e = .exercised ∨
      review check_79cf5b887d7a_17 e = .prohibited ↔ occurred check_79cf5b887d7a_17 e :=
  event_iff check_79cf5b887d7a_17 e
example : tests check_79cf5b887d7a_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文节选
第二十一条（节选）　对具备利用条件的建筑，设计单位和建设单位应当选择合适的可再生能源、清洁能源和节能设备，
正向行为及其限定核对
-/
def check_208942c30fe6_21 : Rule :=
  ⟨"对具备利用条件的建筑，设计单位和建设单位", .duty, none, "选择", "合适的可再生能源、清洁能源和节能设备"⟩
theorem rule_208942c30fe6_21 (e : Evidence) :
    review check_208942c30fe6_21 e = .fulfilled ∨ review check_208942c30fe6_21 e = .exercised ∨
      review check_208942c30fe6_21 e = .prohibited ↔ occurred check_208942c30fe6_21 e :=
  event_iff check_208942c30fe6_21 e
example : tests check_208942c30fe6_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第三十条（节选）　严格控制在天然草原上开展人工饲草料地建设、种植牧草或者饲料作物，确需开展的，应当符合草原保护、建设、利用规划和技术规程，
正向行为及其限定核对
-/
def check_85509be71e2d_30 : Rule :=
  ⟨"严格控制在天然草原上开展人工饲草料地建设、种植牧草或者饲料作物，确需开展的，", .duty, none, "符合", "草原保护、建设、利用规划和技术规程"⟩
theorem rule_85509be71e2d_30 (e : Evidence) :
    review check_85509be71e2d_30 e = .fulfilled ∨ review check_85509be71e2d_30 e = .exercised ∨
      review check_85509be71e2d_30 e = .prohibited ↔ occurred check_85509be71e2d_30 e :=
  event_iff check_85509be71e2d_30 e
example : tests check_85509be71e2d_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省西部地区生态环境保护与建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2
原文节选
第十六条（节选）　在城市规划区和独立工矿区，应当建设污水处理厂，
正向行为及其限定核对
-/
def check_2aea0b61f66b_16 : Rule :=
  ⟨"在城市规划区和独立工矿区，", .duty, none, "建设", "污水处理厂"⟩
theorem rule_2aea0b61f66b_16 (e : Evidence) :
    review check_2aea0b61f66b_16 e = .fulfilled ∨ review check_2aea0b61f66b_16 e = .exercised ∨
      review check_2aea0b61f66b_16 e = .prohibited ↔ occurred check_2aea0b61f66b_16 e :=
  event_iff check_2aea0b61f66b_16 e
example : tests check_2aea0b61f66b_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文节选
第十一条（节选）　经营者经营商品或者提供服务，应当保证商品量或者服务量的准确，
正向行为及其限定核对
-/
def check_b7724ec948d2_11 : Rule :=
  ⟨"经营者经营商品或者提供服务，", .duty, none, "保证", "商品量或者服务量的准确"⟩
theorem rule_b7724ec948d2_11 (e : Evidence) :
    review check_b7724ec948d2_11 e = .fulfilled ∨ review check_b7724ec948d2_11 e = .exercised ∨
      review check_b7724ec948d2_11 e = .prohibited ↔ occurred check_b7724ec948d2_11 e :=
  event_iff check_b7724ec948d2_11 e
example : tests check_b7724ec948d2_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第四十六条（节选）　规模化畜禽养殖场（小区）应当符合有关法律法规及水污染防治规划的要求，
正向行为及其限定核对
-/
def check_219ff7648ca9_46 : Rule :=
  ⟨"规模化畜禽养殖场（小区）", .duty, none, "符合", "有关法律法规及水污染防治规划的要求"⟩
theorem rule_219ff7648ca9_46 (e : Evidence) :
    review check_219ff7648ca9_46 e = .fulfilled ∨ review check_219ff7648ca9_46 e = .exercised ∨
      review check_219ff7648ca9_46 e = .prohibited ↔ occurred check_219ff7648ca9_46 e :=
  event_iff check_219ff7648ca9_46 e
example : tests check_219ff7648ca9_46 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第十七条（节选）　交通运输主管部门应当做好节假日运输的组织调度，
正向行为及其限定核对
-/
def check_116a26f32e0c_17 : Rule :=
  ⟨"交通运输主管部门", .duty, none, "做好", "节假日运输的组织调度"⟩
theorem rule_116a26f32e0c_17 (e : Evidence) :
    review check_116a26f32e0c_17 e = .fulfilled ∨ review check_116a26f32e0c_17 e = .exercised ∨
      review check_116a26f32e0c_17 e = .prohibited ↔ occurred check_116a26f32e0c_17 e :=
  event_iff check_116a26f32e0c_17 e
example : tests check_116a26f32e0c_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第三十七条（节选）　机动车维修、检测从业人员应当具备相应知识和技能。
正向行为及其限定核对
-/
def check_116a26f32e0c_37 : Rule :=
  ⟨"机动车维修、检测从业人员", .duty, none, "具备", "相应知识和技能"⟩
theorem rule_116a26f32e0c_37 (e : Evidence) :
    review check_116a26f32e0c_37 e = .fulfilled ∨ review check_116a26f32e0c_37 e = .exercised ∨
      review check_116a26f32e0c_37 e = .prohibited ↔ occurred check_116a26f32e0c_37 e :=
  event_iff check_116a26f32e0c_37 e
example : tests check_116a26f32e0c_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第十一条（节选）　邮政企业应当保证提供邮政普遍服务的乡镇固定自有邮政营业场所的正常运营。
正向行为及其限定核对
-/
def check_efd5e265efff_11 : Rule :=
  ⟨"邮政企业", .duty, none, "保证", "提供邮政普遍服务的乡镇固定自有邮政营业场所的正常运营"⟩
theorem rule_efd5e265efff_11 (e : Evidence) :
    review check_efd5e265efff_11 e = .fulfilled ∨ review check_efd5e265efff_11 e = .exercised ∨
      review check_efd5e265efff_11 e = .prohibited ↔ occurred check_efd5e265efff_11 e :=
  event_iff check_efd5e265efff_11 e
example : tests check_efd5e265efff_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第十七条（节选）　少数民族聚居地区的邮政营业场所应当提供国家通用语言文字和所在地少数民族语言文字的标示及查询服务，
正向行为及其限定核对
-/
def check_efd5e265efff_17 : Rule :=
  ⟨"少数民族聚居地区的邮政营业场所", .duty, none, "提供", "国家通用语言文字和所在地少数民族语言文字的标示及查询服务"⟩
theorem rule_efd5e265efff_17 (e : Evidence) :
    review check_efd5e265efff_17 e = .fulfilled ∨ review check_efd5e265efff_17 e = .exercised ∨
      review check_efd5e265efff_17 e = .prohibited ↔ occurred check_efd5e265efff_17 e :=
  event_iff check_efd5e265efff_17 e
example : tests check_efd5e265efff_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a20791f51e6
原文节选
第十七条（节选）　商品交易市场开办者应当加强市场监管，
正向行为及其限定核对
-/
def check_47e0ed5558c2_17 : Rule :=
  ⟨"商品交易市场开办者", .duty, none, "加强", "市场监管"⟩
theorem rule_47e0ed5558c2_17 (e : Evidence) :
    review check_47e0ed5558c2_17 e = .fulfilled ∨ review check_47e0ed5558c2_17 e = .exercised ∨
      review check_47e0ed5558c2_17 e = .prohibited ↔ occurred check_47e0ed5558c2_17 e :=
  event_iff check_47e0ed5558c2_17 e
example : tests check_47e0ed5558c2_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第六条（节选）　各级人民政府预算的编制、执行、调整和决算，应当依法履行相应的审查和批准程序，
正向行为及其限定核对
-/
def check_18f635aab24a_6 : Rule :=
  ⟨"各级人民政府预算的编制、执行、调整和决算，", .duty, (some "依法"), "履行", "相应的审查和批准程序"⟩
theorem rule_18f635aab24a_6 (e : Evidence) :
    review check_18f635aab24a_6 e = .fulfilled ∨ review check_18f635aab24a_6 e = .exercised ∨
      review check_18f635aab24a_6 e = .prohibited ↔ occurred check_18f635aab24a_6 e :=
  event_iff check_18f635aab24a_6 e
example : tests check_18f635aab24a_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第二十二条（节选）　集中交易市场的开办者、柜台出租者和展销会举办者，应当依法履行管理职责，
正向行为及其限定核对
-/
def check_3ca79ad0afe8_22 : Rule :=
  ⟨"集中交易市场的开办者、柜台出租者和展销会举办者，", .duty, (some "依法"), "履行", "管理职责"⟩
theorem rule_3ca79ad0afe8_22 (e : Evidence) :
    review check_3ca79ad0afe8_22 e = .fulfilled ∨ review check_3ca79ad0afe8_22 e = .exercised ∨
      review check_3ca79ad0afe8_22 e = .prohibited ↔ occurred check_3ca79ad0afe8_22 e :=
  event_iff check_3ca79ad0afe8_22 e
example : tests check_3ca79ad0afe8_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第二十五条（节选）　矿泉水水源保护区的建设，应当纳入矿泉水资源勘查开发保护规划，
正向行为及其限定核对
-/
def check_c29aecaf7aab_25 : Rule :=
  ⟨"矿泉水水源保护区的建设，", .duty, none, "纳入", "矿泉水资源勘查开发保护规划"⟩
theorem rule_c29aecaf7aab_25 (e : Evidence) :
    review check_c29aecaf7aab_25 e = .fulfilled ∨ review check_c29aecaf7aab_25 e = .exercised ∨
      review check_c29aecaf7aab_25 e = .prohibited ↔ occurred check_c29aecaf7aab_25 e :=
  event_iff check_c29aecaf7aab_25 e
example : tests check_c29aecaf7aab_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第二十二条（节选）　对高句丽王城、王陵及贵族墓葬进行修缮或者修复时，不得改变原状，
禁止行为与对象同案核对
-/
def check_37f9f0266aea_22 : Rule :=
  ⟨"对高句丽王城、王陵及贵族墓葬进行修缮或者修复时，", .ban, none, "改变", "原状"⟩
theorem rule_37f9f0266aea_22 (e : Evidence) :
    review check_37f9f0266aea_22 e = .fulfilled ∨ review check_37f9f0266aea_22 e = .exercised ∨
      review check_37f9f0266aea_22 e = .prohibited ↔ occurred check_37f9f0266aea_22 e :=
  event_iff check_37f9f0266aea_22 e
example : tests check_37f9f0266aea_22 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文节选
第十三条（节选）　黑土地保护总体规划、黑土地保护规划和标准的制定及重大调整应当进行可行性论证，
正向行为及其限定核对
-/
def check_39b7b0810824_13 : Rule :=
  ⟨"黑土地保护总体规划、黑土地保护规划和标准的制定及重大调整", .duty, none, "进行", "可行性论证"⟩
theorem rule_39b7b0810824_13 (e : Evidence) :
    review check_39b7b0810824_13 e = .fulfilled ∨ review check_39b7b0810824_13 e = .exercised ∨
      review check_39b7b0810824_13 e = .prohibited ↔ occurred check_39b7b0810824_13 e :=
  event_iff check_39b7b0810824_13 e
example : tests check_39b7b0810824_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
