import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第三十二条（节选）　市、县（市、区）人民政府及其司法行政主管部门应当保障公共法律服务供给，
正向行为及其限定核对
-/
def check_9fe79acee7f5_32 : Rule :=
  ⟨"市、县（市、区）人民政府及其司法行政主管部门", .duty, none, "保障", "公共法律服务供给"⟩
theorem rule_9fe79acee7f5_32 (e : Evidence) :
    review check_9fe79acee7f5_32 e = .fulfilled ∨ review check_9fe79acee7f5_32 e = .exercised ∨
      review check_9fe79acee7f5_32 e = .prohibited ↔ occurred check_9fe79acee7f5_32 e :=
  event_iff check_9fe79acee7f5_32 e
example : tests check_9fe79acee7f5_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第十二条（节选）　所在地乡镇人民政府、街道办事处应当给予支持和配合。
正向行为及其限定核对
-/
def check_880459fb8959_12 : Rule :=
  ⟨"所在地乡镇人民政府、街道办事处", .duty, none, "给予", "支持和配合"⟩
theorem rule_880459fb8959_12 (e : Evidence) :
    review check_880459fb8959_12 e = .fulfilled ∨ review check_880459fb8959_12 e = .exercised ∨
      review check_880459fb8959_12 e = .prohibited ↔ occurred check_880459fb8959_12 e :=
  event_iff check_880459fb8959_12 e
example : tests check_880459fb8959_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第十五条（节选）　政府设立的公共图书馆应当加强数字资源建设,配备相应的设施设备。
正向行为及其限定核对
-/
def check_880459fb8959_15 : Rule :=
  ⟨"政府设立的公共图书馆", .duty, none, "加强", "数字资源建设,配备相应的设施设备"⟩
theorem rule_880459fb8959_15 (e : Evidence) :
    review check_880459fb8959_15 e = .fulfilled ∨ review check_880459fb8959_15 e = .exercised ∨
      review check_880459fb8959_15 e = .prohibited ↔ occurred check_880459fb8959_15 e :=
  event_iff check_880459fb8959_15 e
example : tests check_880459fb8959_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第二十五条（节选）　在地处偏远、人口稀少的农村地区以及乡村学校,政府设立的公共图书馆可以采用流动图书车、现代物流、数字阅读服务等方式,提供阅读服务,保障基本阅读需求。
可选行为及其限定核对
-/
def check_880459fb8959_25 : Rule :=
  ⟨"在地处偏远、人口稀少的农村地区以及乡村学校,政府设立的公共图书馆", .option, none, "采用", "流动图书车、现代物流、数字阅读服务等方式,提供阅读服务,保障基本阅读需求"⟩
theorem rule_880459fb8959_25 (e : Evidence) :
    review check_880459fb8959_25 e = .fulfilled ∨ review check_880459fb8959_25 e = .exercised ∨
      review check_880459fb8959_25 e = .prohibited ↔ occurred check_880459fb8959_25 e :=
  event_iff check_880459fb8959_25 e
example : tests check_880459fb8959_25 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第三十二条（节选）　市、县(市、区)人民政府应当加强对全民阅读促进活动资金补助使用过程、实施效果、服务效能等方面的监督和评估,提高财政资金的使用效益。
正向行为及其限定核对
-/
def check_880459fb8959_32 : Rule :=
  ⟨"市、县(市、区)人民政府", .duty, none, "加强", "对全民阅读促进活动资金补助使用过程、实施效果、服务效能等方面的监督和评估,提高财政资金的使用效益"⟩
theorem rule_880459fb8959_32 (e : Evidence) :
    review check_880459fb8959_32 e = .fulfilled ∨ review check_880459fb8959_32 e = .exercised ∨
      review check_880459fb8959_32 e = .prohibited ↔ occurred check_880459fb8959_32 e :=
  event_iff check_880459fb8959_32 e
example : tests check_880459fb8959_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第五条（节选）　制定地方性法规应当遵循《中华人民共和国立法法》规定的基本原则，
正向行为及其限定核对
-/
def check_e2036c93dbaf_5 : Rule :=
  ⟨"制定地方性法规", .duty, none, "遵循", "《中华人民共和国立法法》规定的基本原则"⟩
theorem rule_e2036c93dbaf_5 (e : Evidence) :
    review check_e2036c93dbaf_5 e = .fulfilled ∨ review check_e2036c93dbaf_5 e = .exercised ∨
      review check_e2036c93dbaf_5 e = .prohibited ↔ occurred check_e2036c93dbaf_5 e :=
  event_iff check_e2036c93dbaf_5 e
example : tests check_e2036c93dbaf_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第五十条（节选）　法规草案有关内容与本市的其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_e2036c93dbaf_50 : Rule :=
  ⟨"法规草案有关内容与本市的其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_e2036c93dbaf_50 (e : Evidence) :
    review check_e2036c93dbaf_50 e = .fulfilled ∨ review check_e2036c93dbaf_50 e = .exercised ∨
      review check_e2036c93dbaf_50 e = .prohibited ↔ occurred check_e2036c93dbaf_50 e :=
  event_iff check_e2036c93dbaf_50 e
example : tests check_e2036c93dbaf_50 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第四条（节选）　老年人的子女以及其他依法负有赡养、扶养义务的人，应当履行对老年人经济供养、生活照料、健康照护和精神慰藉等义务。
正向行为及其限定核对
-/
def check_bbae76bc49ab_4 : Rule :=
  ⟨"老年人的子女以及其他依法负有赡养、扶养义务的人，", .duty, none, "履行", "对老年人经济供养、生活照料、健康照护和精神慰藉等义务"⟩
theorem rule_bbae76bc49ab_4 (e : Evidence) :
    review check_bbae76bc49ab_4 e = .fulfilled ∨ review check_bbae76bc49ab_4 e = .exercised ∨
      review check_bbae76bc49ab_4 e = .prohibited ↔ occurred check_bbae76bc49ab_4 e :=
  event_iff check_bbae76bc49ab_4 e
example : tests check_bbae76bc49ab_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第八条（节选）　市容环境卫生、文化、教育、卫生等部门、社区居民委员会以及机场、车站、码头等公共场所的经营单位或者管理单位，应当加强市容环境卫生法律、法规和科学知识的宣传教育，
正向行为及其限定核对
-/
def check_82ed56df4de1_8 : Rule :=
  ⟨"市容环境卫生、文化、教育、卫生等部门、社区居民委员会以及机场、车站、码头等公共场所的经营单位或者管理单位，", .duty, none, "加强", "市容环境卫生法律、法规和科学知识的宣传教育"⟩
theorem rule_82ed56df4de1_8 (e : Evidence) :
    review check_82ed56df4de1_8 e = .fulfilled ∨ review check_82ed56df4de1_8 e = .exercised ∨
      review check_82ed56df4de1_8 e = .prohibited ↔ occurred check_82ed56df4de1_8 e :=
  event_iff check_82ed56df4de1_8 e
example : tests check_82ed56df4de1_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第九条（节选）　市容环境卫生主管部门应当加强智慧城管建设，
正向行为及其限定核对
-/
def check_82ed56df4de1_9 : Rule :=
  ⟨"市容环境卫生主管部门", .duty, none, "加强", "智慧城管建设"⟩
theorem rule_82ed56df4de1_9 (e : Evidence) :
    review check_82ed56df4de1_9 e = .fulfilled ∨ review check_82ed56df4de1_9 e = .exercised ∨
      review check_82ed56df4de1_9 e = .prohibited ↔ occurred check_82ed56df4de1_9 e :=
  event_iff check_82ed56df4de1_9 e
example : tests check_82ed56df4de1_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第八条（节选）　新建、扩建高架路、隧道、地下通道、大型以及特大型桥梁等市政设施确需配备养护管理用房的，城市管理部门应当提出规模和建设要求，
正向行为及其限定核对
-/
def check_dc034aa30139_8 : Rule :=
  ⟨"新建、扩建高架路、隧道、地下通道、大型以及特大型桥梁等市政设施确需配备养护管理用房的，城市管理部门", .duty, none, "提出", "规模和建设要求"⟩
theorem rule_dc034aa30139_8 (e : Evidence) :
    review check_dc034aa30139_8 e = .fulfilled ∨ review check_dc034aa30139_8 e = .exercised ∨
      review check_dc034aa30139_8 e = .prohibited ↔ occurred check_dc034aa30139_8 e :=
  event_iff check_dc034aa30139_8 e
example : tests check_dc034aa30139_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第四十四条（节选）　本行政区域内城镇开发边界之外其他管辖区域的市政设施，以及按照市政设施标准建设的农村公共基础设施，可以参照适用本条例。
可选行为及其限定核对
-/
def check_dc034aa30139_44 : Rule :=
  ⟨"本行政区域内城镇开发边界之外其他管辖区域的市政设施，以及按照市政设施标准建设的农村公共基础设施，", .option, none, "参照", "适用本条例"⟩
theorem rule_dc034aa30139_44 (e : Evidence) :
    review check_dc034aa30139_44 e = .fulfilled ∨ review check_dc034aa30139_44 e = .exercised ∨
      review check_dc034aa30139_44 e = .prohibited ↔ occurred check_dc034aa30139_44 e :=
  event_iff check_dc034aa30139_44 e
example : tests check_dc034aa30139_44 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第二十五条（节选）　市、县（市、区）农业农村等有关部门应当加大对瓯柑产品的宣传、推介，
正向行为及其限定核对
-/
def check_0c1985eb45d7_25 : Rule :=
  ⟨"市、县（市、区）农业农村等有关部门", .duty, none, "加大", "对瓯柑产品的宣传、推介"⟩
theorem rule_0c1985eb45d7_25 (e : Evidence) :
    review check_0c1985eb45d7_25 e = .fulfilled ∨ review check_0c1985eb45d7_25 e = .exercised ∨
      review check_0c1985eb45d7_25 e = .prohibited ↔ occurred check_0c1985eb45d7_25 e :=
  event_iff check_0c1985eb45d7_25 e
example : tests check_0c1985eb45d7_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《温州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28
原文节选
第二十条（节选）　因电梯使用管理单位无法联系，致使电梯定期检验工作无法实施的，特种设备安全监督管理部门应当采用公告方式停用电梯，
正向行为及其限定核对
-/
def check_66a98cf0ce13_20 : Rule :=
  ⟨"因电梯使用管理单位无法联系，致使电梯定期检验工作无法实施的，特种设备安全监督管理部门", .duty, none, "采用", "公告方式停用电梯"⟩
theorem rule_66a98cf0ce13_20 (e : Evidence) :
    review check_66a98cf0ce13_20 e = .fulfilled ∨ review check_66a98cf0ce13_20 e = .exercised ∨
      review check_66a98cf0ce13_20 e = .prohibited ↔ occurred check_66a98cf0ce13_20 e :=
  event_iff check_66a98cf0ce13_20 e
example : tests check_66a98cf0ce13_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
