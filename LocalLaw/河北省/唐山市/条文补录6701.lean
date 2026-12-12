import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第十九条（节选）　市12345热线工作机构应当设置政务服务、公共服务、营商环境等重点领域专席和重大活动专席，
同一记录办理事项核对
-/
def check_1880feb9a82f_19 : Rule :=
  ⟨"市12345热线工作机构应当", false, .actSetUp, "政务服务、公共服务、营商环境等重点领域专席和重大活动专席"⟩
theorem rule_1880feb9a82f_19 (e : Evidence) :
    review check_1880feb9a82f_19 e = .matched ↔ backed check_1880feb9a82f_19 e :=
  matched_iff check_1880feb9a82f_19 e
example : tests check_1880feb9a82f_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第二十一条（节选）　市、县级12345热线主管机关应当建立联席会议制度，
同一记录办理事项核对
-/
def check_1880feb9a82f_21 : Rule :=
  ⟨"市、县级12345热线主管机关应当", false, .actBuild, "联席会议制度"⟩
theorem rule_1880feb9a82f_21 (e : Evidence) :
    review check_1880feb9a82f_21 e = .matched ↔ backed check_1880feb9a82f_21 e :=
  matched_iff check_1880feb9a82f_21 e
example : tests check_1880feb9a82f_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文节选
第十四条（节选）　养犬登记证和犬牌费用、年检登记服务费用的标准应当遵循市场化原则，
同一记录办理事项核对
-/
def check_95c68c1d4b17_14 : Rule :=
  ⟨"养犬登记证和犬牌费用、年检登记服务费用的标准应当", false, .actFollow, "市场化原则"⟩
theorem rule_95c68c1d4b17_14 (e : Evidence) :
    review check_95c68c1d4b17_14 e = .matched ↔ backed check_95c68c1d4b17_14 e :=
  matched_iff check_95c68c1d4b17_14 e
example : tests check_95c68c1d4b17_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文节选
第二十七条（节选）　居（村）民、业主应当遵守公约。
同一记录办理事项核对
-/
def check_95c68c1d4b17_27 : Rule :=
  ⟨"居（村）民、业主应当", false, .actObserve, "公约"⟩
theorem rule_95c68c1d4b17_27 (e : Evidence) :
    review check_95c68c1d4b17_27 e = .matched ↔ backed check_95c68c1d4b17_27 e :=
  matched_iff check_95c68c1d4b17_27 e
example : tests check_95c68c1d4b17_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第十三条（节选）　农村公路建设应当落实生态保护和水土保持要求，
同一记录办理事项核对
-/
def check_ac3e881e7463_13 : Rule :=
  ⟨"农村公路建设应当", false, .actImplement, "生态保护和水土保持要求"⟩
theorem rule_ac3e881e7463_13 (e : Evidence) :
    review check_ac3e881e7463_13 e = .matched ↔ backed check_ac3e881e7463_13 e :=
  matched_iff check_ac3e881e7463_13 e
example : tests check_ac3e881e7463_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第二十三条（节选）　乡镇人民政府的养护组织，负责辖区内乡道、村道的养护工作，并可以采取多种形式组织沿线单位和村民进行养护。
同一记录可选事项核对
-/
def check_ac3e881e7463_23 : Rule :=
  ⟨"乡镇人民政府的养护组织，负责辖区内乡道、村道的养护工作，并可以", true, .actTake, "多种形式组织沿线单位和村民进行养护"⟩
theorem rule_ac3e881e7463_23 (e : Evidence) :
    review check_ac3e881e7463_23 e = .matched ↔ backed check_ac3e881e7463_23 e :=
  matched_iff check_ac3e881e7463_23 e
example : tests check_ac3e881e7463_23 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文节选
第十三条（节选）　巡游车在投入营运前应当办理道路运输证，
同一记录办理事项核对
-/
def check_339beb2e424b_13 : Rule :=
  ⟨"巡游车在投入营运前应当", false, .actProcess, "道路运输证"⟩
theorem rule_339beb2e424b_13 (e : Evidence) :
    review check_339beb2e424b_13 e = .matched ↔ backed check_339beb2e424b_13 e :=
  matched_iff check_339beb2e424b_13 e
example : tests check_339beb2e424b_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文节选
第二十二条（节选）　网约车在投入营运前应当办理网络预约出租汽车运输证，
同一记录办理事项核对
-/
def check_339beb2e424b_22 : Rule :=
  ⟨"网约车在投入营运前应当", false, .actProcess, "网络预约出租汽车运输证"⟩
theorem rule_339beb2e424b_22 (e : Evidence) :
    review check_339beb2e424b_22 e = .matched ↔ backed check_339beb2e424b_22 e :=
  matched_iff check_339beb2e424b_22 e
example : tests check_339beb2e424b_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第三条（节选）　本市地方立法应当遵循《中华人民共和国立法法》、《河北省地方立法条例》规定的基本原则，
同一记录办理事项核对
-/
def check_f42f8f9dbd44_3 : Rule :=
  ⟨"本市地方立法应当", false, .actFollow, "《中华人民共和国立法法》、《河北省地方立法条例》规定的基本原则"⟩
theorem rule_f42f8f9dbd44_3 (e : Evidence) :
    review check_f42f8f9dbd44_3 e = .matched ↔ backed check_f42f8f9dbd44_3 e :=
  matched_iff check_f42f8f9dbd44_3 e
example : tests check_f42f8f9dbd44_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第四条（节选）　志愿服务活动应当遵循自愿、平等、合法、诚信和公益性的原则。
同一记录办理事项核对
-/
def check_871dc37d252a_4 : Rule :=
  ⟨"志愿服务活动应当", false, .actFollow, "自愿、平等、合法、诚信和公益性的原则"⟩
theorem rule_871dc37d252a_4 (e : Evidence) :
    review check_871dc37d252a_4 e = .matched ↔ backed check_871dc37d252a_4 e :=
  matched_iff check_871dc37d252a_4 e
example : tests check_871dc37d252a_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《唐山市档案工作管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
原文节选
第十三条（节选）　在资产清理结束之前，原单位应当保管好全部档案资料及其目录，
同一记录办理事项核对
-/
def check_1ee9238dac74_13 : Rule :=
  ⟨"在资产清理结束之前，原单位应当", false, .actKeep, "好全部档案资料及其目录"⟩
theorem rule_1ee9238dac74_13 (e : Evidence) :
    review check_1ee9238dac74_13 e = .matched ↔ backed check_1ee9238dac74_13 e :=
  matched_iff check_1ee9238dac74_13 e
example : tests check_1ee9238dac74_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第三十九条（节选）　被检查单位和有关人员应当接受行政机关依法实施的监督检查，
同一记录办理事项核对
-/
def check_931d96bd138a_39 : Rule :=
  ⟨"被检查单位和有关人员应当", false, .actUndergo, "行政机关依法实施的监督检查"⟩
theorem rule_931d96bd138a_39 (e : Evidence) :
    review check_931d96bd138a_39 e = .matched ↔ backed check_931d96bd138a_39 e :=
  matched_iff check_931d96bd138a_39 e
example : tests check_931d96bd138a_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《唐山市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070
原文节选
第十七条（节选）　加强管道直饮水、现场制售饮用水的卫生监督管理工作，管道直饮水或者现场制售饮用水的经营管理者应当建立健全卫生管理制度，
同一记录办理事项核对
-/
def check_7a147b275d23_17 : Rule :=
  ⟨"加强管道直饮水、现场制售饮用水的卫生监督管理工作，管道直饮水或者现场制售饮用水的经营管理者应当", false, .actBuildAndImprove, "卫生管理制度"⟩
theorem rule_7a147b275d23_17 (e : Evidence) :
    review check_7a147b275d23_17 e = .matched ↔ backed check_7a147b275d23_17 e :=
  matched_iff check_7a147b275d23_17 e
example : tests check_7a147b275d23_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第五十七条（节选）　物业服务合同期限届满前，业主委员会或者物业管理委员会应当组织召开业主大会，
同一记录办理事项核对
-/
def check_25c00395baee_57 : Rule :=
  ⟨"物业服务合同期限届满前，业主委员会或者物业管理委员会应当", false, .actOrganize, "召开业主大会"⟩
theorem rule_25c00395baee_57 (e : Evidence) :
    review check_25c00395baee_57 e = .matched ↔ backed check_25c00395baee_57 e :=
  matched_iff check_25c00395baee_57 e
example : tests check_25c00395baee_57 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文节选
第三条（节选）　开展工资集体协商、签订工资集体合同，应当遵循合法、公开、平等、诚信、协商一致的原则，
同一记录办理事项核对
-/
def check_eebbfd0624f9_3 : Rule :=
  ⟨"开展工资集体协商、签订工资集体合同，应当", false, .actFollow, "合法、公开、平等、诚信、协商一致的原则"⟩
theorem rule_eebbfd0624f9_3 (e : Evidence) :
    review check_eebbfd0624f9_3 e = .matched ↔ backed check_eebbfd0624f9_3 e :=
  matched_iff check_eebbfd0624f9_3 e
example : tests check_eebbfd0624f9_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文节选
第十一条（节选）　如果发生企业方用工需求减少等情形，为不裁员或者少裁员，经劳动关系双方平等协商可以采取灵活用工等措施。
同一记录可选事项核对
-/
def check_eebbfd0624f9_11 : Rule :=
  ⟨"如果发生企业方用工需求减少等情形，为不裁员或者少裁员，经劳动关系双方平等协商可以", true, .actTake, "灵活用工等措施"⟩
theorem rule_eebbfd0624f9_11 (e : Evidence) :
    review check_eebbfd0624f9_11 e = .matched ↔ backed check_eebbfd0624f9_11 e :=
  matched_iff check_eebbfd0624f9_11 e
example : tests check_eebbfd0624f9_11 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第三条（节选）　开展预防未成年人犯罪工作，应当遵循未成年人成长规律，
同一记录办理事项核对
-/
def check_81ba530044de_3 : Rule :=
  ⟨"开展预防未成年人犯罪工作，应当", false, .actFollow, "未成年人成长规律"⟩
theorem rule_81ba530044de_3 (e : Evidence) :
    review check_81ba530044de_3 e = .matched ↔ backed check_81ba530044de_3 e :=
  matched_iff check_81ba530044de_3 e
example : tests check_81ba530044de_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
