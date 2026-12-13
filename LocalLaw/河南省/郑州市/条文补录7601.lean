import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《郑州商代都城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf
原文节选
第三条（节选）　郑州商代都城遗址保护应当贯彻国家文物工作方针，
正向行为及其限定核对
-/
def check_842378fc4b13_3 : Rule :=
  ⟨"郑州商代都城遗址保护", .duty, none, "贯彻", "国家文物工作方针"⟩
theorem rule_842378fc4b13_3 (e : Evidence) :
    review check_842378fc4b13_3 e = .fulfilled ∨ review check_842378fc4b13_3 e = .exercised ∨
      review check_842378fc4b13_3 e = .prohibited ↔ occurred check_842378fc4b13_3 e :=
  event_iff check_842378fc4b13_3 e
example : tests check_842378fc4b13_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81b0141c16b0
原文节选
第十条（节选）　有关部门应当明确要求项目承担单位在计划任务书或者合同书中承诺申请专利。
正向行为及其限定核对
-/
def check_9e9baa383560_10 : Rule :=
  ⟨"有关部门", .duty, none, "明确", "要求项目承担单位在计划任务书或者合同书中承诺申请专利"⟩
theorem rule_9e9baa383560_10 (e : Evidence) :
    review check_9e9baa383560_10 e = .fulfilled ∨ review check_9e9baa383560_10 e = .exercised ∨
      review check_9e9baa383560_10 e = .prohibited ↔ occurred check_9e9baa383560_10 e :=
  event_iff check_9e9baa383560_10 e
example : tests check_9e9baa383560_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文节选
第三十三条（节选）　社会保险经办机构应当保证基本养老保险金和其他基本养老保险待遇按时足额发放，
正向行为及其限定核对
-/
def check_4f0a86bc985c_33 : Rule :=
  ⟨"社会保险经办机构", .duty, none, "保证", "基本养老保险金和其他基本养老保险待遇按时足额发放"⟩
theorem rule_4f0a86bc985c_33 (e : Evidence) :
    review check_4f0a86bc985c_33 e = .fulfilled ∨ review check_4f0a86bc985c_33 e = .exercised ∨
      review check_4f0a86bc985c_33 e = .prohibited ↔ occurred check_4f0a86bc985c_33 e :=
  event_iff check_4f0a86bc985c_33 e
example : tests check_4f0a86bc985c_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第二十九条（节选）　城市道路路内停车泊位的设置应当符合相关法律法规、技术规范和标准，
正向行为及其限定核对
-/
def check_35b11c7e1a24_29 : Rule :=
  ⟨"城市道路路内停车泊位的设置", .duty, none, "符合", "相关法律法规、技术规范和标准"⟩
theorem rule_35b11c7e1a24_29 (e : Evidence) :
    review check_35b11c7e1a24_29 e = .fulfilled ∨ review check_35b11c7e1a24_29 e = .exercised ∨
      review check_35b11c7e1a24_29 e = .prohibited ↔ occurred check_35b11c7e1a24_29 e :=
  event_iff check_35b11c7e1a24_29 e
example : tests check_35b11c7e1a24_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第六条（节选）　用人单位通过第五条第（二）项、第（三）项、第（四）项途径招收劳动者，应当出示营业执照或者登记证书、单位委托书、经办人身份证件，
正向行为及其限定核对
-/
def check_2dff372d98cb_6 : Rule :=
  ⟨"用人单位通过第五条第（二）项、第（三）项、第（四）项途径招收劳动者，", .duty, none, "出示", "营业执照或者登记证书、单位委托书、经办人身份证件"⟩
theorem rule_2dff372d98cb_6 (e : Evidence) :
    review check_2dff372d98cb_6 e = .fulfilled ∨ review check_2dff372d98cb_6 e = .exercised ∨
      review check_2dff372d98cb_6 e = .prohibited ↔ occurred check_2dff372d98cb_6 e :=
  event_iff check_2dff372d98cb_6 e
example : tests check_2dff372d98cb_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市双槐树遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919b9aae062675
原文节选
第三条（节选）　双槐树遗址保护应当贯彻国家文物工作方针，
正向行为及其限定核对
-/
def check_999762774db8_3 : Rule :=
  ⟨"双槐树遗址保护", .duty, none, "贯彻", "国家文物工作方针"⟩
theorem rule_999762774db8_3 (e : Evidence) :
    review check_999762774db8_3 e = .fulfilled ∨ review check_999762774db8_3 e = .exercised ∨
      review check_999762774db8_3 e = .prohibited ↔ occurred check_999762774db8_3 e :=
  event_iff check_999762774db8_3 e
example : tests check_999762774db8_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第五条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_c00845561029_5 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_c00845561029_5 (e : Evidence) :
    review check_c00845561029_5 e = .fulfilled ∨ review check_c00845561029_5 e = .exercised ∨
      review check_c00845561029_5 e = .prohibited ↔ occurred check_c00845561029_5 e :=
  event_iff check_c00845561029_5 e
example : tests check_c00845561029_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第七条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_c00845561029_7 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_c00845561029_7 (e : Evidence) :
    review check_c00845561029_7 e = .fulfilled ∨ review check_c00845561029_7 e = .exercised ∨
      review check_c00845561029_7 e = .prohibited ↔ occurred check_c00845561029_7 e :=
  event_iff check_c00845561029_7 e
example : tests check_c00845561029_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第二十四条（节选）　任何单位和个人都应当保护城市公共供水设施，
正向行为及其限定核对
-/
def check_9ce0e58db64b_24 : Rule :=
  ⟨"任何单位和个人都", .duty, none, "保护", "城市公共供水设施"⟩
theorem rule_9ce0e58db64b_24 (e : Evidence) :
    review check_9ce0e58db64b_24 e = .fulfilled ∨ review check_9ce0e58db64b_24 e = .exercised ∨
      review check_9ce0e58db64b_24 e = .prohibited ↔ occurred check_9ce0e58db64b_24 e :=
  event_iff check_9ce0e58db64b_24 e
example : tests check_9ce0e58db64b_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第二十三条（节选）　城市规划和建设应当合理安排地上、地下管线的位置及走向。
正向行为及其限定核对
-/
def check_69f5f8104f3f_23 : Rule :=
  ⟨"城市规划和建设", .duty, (some "合理"), "安排", "地上、地下管线的位置及走向"⟩
theorem rule_69f5f8104f3f_23 (e : Evidence) :
    review check_69f5f8104f3f_23 e = .fulfilled ∨ review check_69f5f8104f3f_23 e = .exercised ∨
      review check_69f5f8104f3f_23 e = .prohibited ↔ occurred check_69f5f8104f3f_23 e :=
  event_iff check_69f5f8104f3f_23 e
example : tests check_69f5f8104f3f_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第三十条（节选）　设置户外广告不得影响绿化植物正常生长，
禁止行为与对象同案核对
-/
def check_69f5f8104f3f_30 : Rule :=
  ⟨"设置户外广告", .ban, none, "影响", "绿化植物正常生长"⟩
theorem rule_69f5f8104f3f_30 (e : Evidence) :
    review check_69f5f8104f3f_30 e = .fulfilled ∨ review check_69f5f8104f3f_30 e = .exercised ∨
      review check_69f5f8104f3f_30 e = .prohibited ↔ occurred check_69f5f8104f3f_30 e :=
  event_iff check_69f5f8104f3f_30 e
example : tests check_69f5f8104f3f_30 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第八条（节选）　任何单位和个人都应当自觉维护城市市容和环境卫生整洁，
正向行为及其限定核对
-/
def check_6c397e3ba8c3_8 : Rule :=
  ⟨"任何单位和个人都", .duty, (some "自觉"), "维护", "城市市容和环境卫生整洁"⟩
theorem rule_6c397e3ba8c3_8 (e : Evidence) :
    review check_6c397e3ba8c3_8 e = .fulfilled ∨ review check_6c397e3ba8c3_8 e = .exercised ∨
      review check_6c397e3ba8c3_8 e = .prohibited ↔ occurred check_6c397e3ba8c3_8 e :=
  event_iff check_6c397e3ba8c3_8 e
example : tests check_6c397e3ba8c3_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第十条（节选）　市、县（市）、区市容和环境卫生行政主管部门和文化广电和旅游、教育、卫生健康等部门，以及机场、车站、旅游景点等公共场所的经营或者管理单位，应当加强对市容和环境卫生的宣传教育，
正向行为及其限定核对
-/
def check_6c397e3ba8c3_10 : Rule :=
  ⟨"市、县（市）、区市容和环境卫生行政主管部门和文化广电和旅游、教育、卫生健康等部门，以及机场、车站、旅游景点等公共场所的经营或者管理单位，", .duty, none, "加强", "对市容和环境卫生的宣传教育"⟩
theorem rule_6c397e3ba8c3_10 (e : Evidence) :
    review check_6c397e3ba8c3_10 e = .fulfilled ∨ review check_6c397e3ba8c3_10 e = .exercised ∨
      review check_6c397e3ba8c3_10 e = .prohibited ↔ occurred check_6c397e3ba8c3_10 e :=
  event_iff check_6c397e3ba8c3_10 e
example : tests check_6c397e3ba8c3_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第十四条（节选）　城市道路及其附属设施应当保持整洁、完好，
正向行为及其限定核对
-/
def check_6c397e3ba8c3_14 : Rule :=
  ⟨"城市道路及其附属设施", .duty, none, "保持", "整洁、完好"⟩
theorem rule_6c397e3ba8c3_14 (e : Evidence) :
    review check_6c397e3ba8c3_14 e = .fulfilled ∨ review check_6c397e3ba8c3_14 e = .exercised ∨
      review check_6c397e3ba8c3_14 e = .prohibited ↔ occurred check_6c397e3ba8c3_14 e :=
  event_iff check_6c397e3ba8c3_14 e
example : tests check_6c397e3ba8c3_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第二十五条（节选）　在广场、立交桥及沿街设置招贴栏、报栏、画廊、标示牌或者悬挂非广告类宣传品的，应当符合城市规划和容貌标准，
正向行为及其限定核对
-/
def check_6c397e3ba8c3_25 : Rule :=
  ⟨"在广场、立交桥及沿街设置招贴栏、报栏、画廊、标示牌或者悬挂非广告类宣传品的，", .duty, none, "符合", "城市规划和容貌标准"⟩
theorem rule_6c397e3ba8c3_25 (e : Evidence) :
    review check_6c397e3ba8c3_25 e = .fulfilled ∨ review check_6c397e3ba8c3_25 e = .exercised ∨
      review check_6c397e3ba8c3_25 e = .prohibited ↔ occurred check_6c397e3ba8c3_25 e :=
  event_iff check_6c397e3ba8c3_25 e
example : tests check_6c397e3ba8c3_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第二十八条（节选）　设置户外广告不得影响市容市貌。
禁止行为与对象同案核对
-/
def check_6c397e3ba8c3_28 : Rule :=
  ⟨"设置户外广告", .ban, none, "影响", "市容市貌"⟩
theorem rule_6c397e3ba8c3_28 (e : Evidence) :
    review check_6c397e3ba8c3_28 e = .fulfilled ∨ review check_6c397e3ba8c3_28 e = .exercised ∨
      review check_6c397e3ba8c3_28 e = .prohibited ↔ occurred check_6c397e3ba8c3_28 e :=
  event_iff check_6c397e3ba8c3_28 e
example : tests check_6c397e3ba8c3_28 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第八条（节选）　从事房地产开发的企业，应当具备国家、省规定的相应资质。
正向行为及其限定核对
-/
def check_5ff23682b654_8 : Rule :=
  ⟨"从事房地产开发的企业，", .duty, none, "具备", "国家、省规定的相应资质"⟩
theorem rule_5ff23682b654_8 (e : Evidence) :
    review check_5ff23682b654_8 e = .fulfilled ∨ review check_5ff23682b654_8 e = .exercised ∨
      review check_5ff23682b654_8 e = .prohibited ↔ occurred check_5ff23682b654_8 e :=
  event_iff check_5ff23682b654_8 e
example : tests check_5ff23682b654_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第二十八条（节选）　提供饮食、洗浴、住宿等服务的单位和个人，应当使用天然气、液化石油气、电或者其他清洁低碳能源。
正向行为及其限定核对
-/
def check_9879d3c21ec6_28 : Rule :=
  ⟨"提供饮食、洗浴、住宿等服务的单位和个人，", .duty, none, "使用", "天然气、液化石油气、电或者其他清洁低碳能源"⟩
theorem rule_9879d3c21ec6_28 (e : Evidence) :
    review check_9879d3c21ec6_28 e = .fulfilled ∨ review check_9879d3c21ec6_28 e = .exercised ∨
      review check_9879d3c21ec6_28 e = .prohibited ↔ occurred check_9879d3c21ec6_28 e :=
  event_iff check_9879d3c21ec6_28 e
example : tests check_9879d3c21ec6_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市嵩山历史建筑群保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
原文节选
第二十四条（节选）　嵩山历史建筑修缮、保养的勘察、设计和施工，应当委托具备相应文物保护工程资质的单位承担。
正向行为及其限定核对
-/
def check_77057484193a_24 : Rule :=
  ⟨"嵩山历史建筑修缮、保养的勘察、设计和施工，", .duty, none, "委托", "具备相应文物保护工程资质的单位承担"⟩
theorem rule_77057484193a_24 (e : Evidence) :
    review check_77057484193a_24 e = .fulfilled ∨ review check_77057484193a_24 e = .exercised ∨
      review check_77057484193a_24 e = .prohibited ↔ occurred check_77057484193a_24 e :=
  event_iff check_77057484193a_24 e
example : tests check_77057484193a_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第三条（节选）　滨河公园的规划、建设与管理应当服从郑州市防洪规划，
正向行为及其限定核对
-/
def check_2e5743afd033_3 : Rule :=
  ⟨"滨河公园的规划、建设与管理", .duty, none, "服从", "郑州市防洪规划"⟩
theorem rule_2e5743afd033_3 (e : Evidence) :
    review check_2e5743afd033_3 e = .fulfilled ∨ review check_2e5743afd033_3 e = .exercised ∨
      review check_2e5743afd033_3 e = .prohibited ↔ occurred check_2e5743afd033_3 e :=
  event_iff check_2e5743afd033_3 e
example : tests check_2e5743afd033_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第九条（节选）　滨河公园的规划建设应当服从国土空间规划，
正向行为及其限定核对
-/
def check_2e5743afd033_9 : Rule :=
  ⟨"滨河公园的规划建设", .duty, none, "服从", "国土空间规划"⟩
theorem rule_2e5743afd033_9 (e : Evidence) :
    review check_2e5743afd033_9 e = .fulfilled ∨ review check_2e5743afd033_9 e = .exercised ∨
      review check_2e5743afd033_9 e = .prohibited ↔ occurred check_2e5743afd033_9 e :=
  event_iff check_2e5743afd033_9 e
example : tests check_2e5743afd033_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第五条（节选）　市政工程设施建设应当服从国土空间总体规划，
正向行为及其限定核对
-/
def check_dacd27a390c5_5 : Rule :=
  ⟨"市政工程设施建设", .duty, none, "服从", "国土空间总体规划"⟩
theorem rule_dacd27a390c5_5 (e : Evidence) :
    review check_dacd27a390c5_5 e = .fulfilled ∨ review check_dacd27a390c5_5 e = .exercised ∨
      review check_dacd27a390c5_5 e = .prohibited ↔ occurred check_dacd27a390c5_5 e :=
  event_iff check_dacd27a390c5_5 e
example : tests check_dacd27a390c5_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第六条（节选）　市政工程设施管理工作应当贯彻统一管理、加强养护、积极改善、逐步提高的方针，
正向行为及其限定核对
-/
def check_dacd27a390c5_6 : Rule :=
  ⟨"市政工程设施管理工作", .duty, none, "贯彻", "统一管理、加强养护、积极改善、逐步提高的方针"⟩
theorem rule_dacd27a390c5_6 (e : Evidence) :
    review check_dacd27a390c5_6 e = .fulfilled ∨ review check_dacd27a390c5_6 e = .exercised ∨
      review check_dacd27a390c5_6 e = .prohibited ↔ occurred check_dacd27a390c5_6 e :=
  event_iff check_dacd27a390c5_6 e
example : tests check_dacd27a390c5_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第八条（节选）　依附于城市道路建设各种管线、杆线及亭、棚、台、箱、井等设施的，不得妨碍车辆、行人通行，
禁止行为与对象同案核对
-/
def check_dacd27a390c5_8 : Rule :=
  ⟨"依附于城市道路建设各种管线、杆线及亭、棚、台、箱、井等设施的，", .ban, none, "妨碍", "车辆、行人通行"⟩
theorem rule_dacd27a390c5_8 (e : Evidence) :
    review check_dacd27a390c5_8 e = .fulfilled ∨ review check_dacd27a390c5_8 e = .exercised ∨
      review check_dacd27a390c5_8 e = .prohibited ↔ occurred check_dacd27a390c5_8 e :=
  event_iff check_dacd27a390c5_8 e
example : tests check_dacd27a390c5_8 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第三十六条（节选）　城乡建设行政主管部门对安全生产文明施工措施费用提取使用情况进行监督，可以依法委托有资质的审计机构对其进行审计，
可选行为及其限定核对
-/
def check_679eae8673c3_36 : Rule :=
  ⟨"城乡建设行政主管部门对安全生产文明施工措施费用提取使用情况进行监督，", .option, (some "依法"), "委托", "有资质的审计机构对其进行审计"⟩
theorem rule_679eae8673c3_36 (e : Evidence) :
    review check_679eae8673c3_36 e = .fulfilled ∨ review check_679eae8673c3_36 e = .exercised ∨
      review check_679eae8673c3_36 e = .prohibited ↔ occurred check_679eae8673c3_36 e :=
  event_iff check_679eae8673c3_36 e
example : tests check_679eae8673c3_36 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第三十七条（节选）　县（市）、区有关部门应当引导村民对自建房屋实行规范化管理，
正向行为及其限定核对
-/
def check_46296775661d_37 : Rule :=
  ⟨"县（市）、区有关部门", .duty, none, "引导", "村民对自建房屋实行规范化管理"⟩
theorem rule_46296775661d_37 (e : Evidence) :
    review check_46296775661d_37 e = .fulfilled ∨ review check_46296775661d_37 e = .exercised ∨
      review check_46296775661d_37 e = .prohibited ↔ occurred check_46296775661d_37 e :=
  event_iff check_46296775661d_37 e
example : tests check_46296775661d_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第十二条（节选）　公民应当维护公共秩序，
正向行为及其限定核对
-/
def check_e743afd45c70_12 : Rule :=
  ⟨"公民", .duty, none, "维护", "公共秩序"⟩
theorem rule_e743afd45c70_12 (e : Evidence) :
    review check_e743afd45c70_12 e = .fulfilled ∨ review check_e743afd45c70_12 e = .exercised ∨
      review check_e743afd45c70_12 e = .prohibited ↔ occurred check_e743afd45c70_12 e :=
  event_iff check_e743afd45c70_12 e
example : tests check_e743afd45c70_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第三十条（节选）　市、县（市、区）精神文明建设工作机构、各有关行政主管部门及单位，应当宣传文明行为、文明礼仪、文明范例，
正向行为及其限定核对
-/
def check_e743afd45c70_30 : Rule :=
  ⟨"市、县（市、区）精神文明建设工作机构、各有关行政主管部门及单位，", .duty, none, "宣传", "文明行为、文明礼仪、文明范例"⟩
theorem rule_e743afd45c70_30 (e : Evidence) :
    review check_e743afd45c70_30 e = .fulfilled ∨ review check_e743afd45c70_30 e = .exercised ∨
      review check_e743afd45c70_30 e = .prohibited ↔ occurred check_e743afd45c70_30 e :=
  event_iff check_e743afd45c70_30 e
example : tests check_e743afd45c70_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第三十五条（节选）　学校应当加强文明校园建设，
正向行为及其限定核对
-/
def check_e743afd45c70_35 : Rule :=
  ⟨"学校", .duty, none, "加强", "文明校园建设"⟩
theorem rule_e743afd45c70_35 (e : Evidence) :
    review check_e743afd45c70_35 e = .fulfilled ∨ review check_e743afd45c70_35 e = .exercised ∨
      review check_e743afd45c70_35 e = .prohibited ↔ occurred check_e743afd45c70_35 e :=
  event_iff check_e743afd45c70_35 e
example : tests check_e743afd45c70_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第十六条（节选）　机动车维修作业，不得占用城市道路和公共场所，
禁止行为与对象同案核对
-/
def check_cb80a7714523_16 : Rule :=
  ⟨"机动车维修作业，", .ban, none, "占用", "城市道路和公共场所"⟩
theorem rule_cb80a7714523_16 (e : Evidence) :
    review check_cb80a7714523_16 e = .fulfilled ∨ review check_cb80a7714523_16 e = .exercised ∨
      review check_cb80a7714523_16 e = .prohibited ↔ occurred check_cb80a7714523_16 e :=
  event_iff check_cb80a7714523_16 e
example : tests check_cb80a7714523_16 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第十条（节选）　业主可以依法委托物业使用人行使业主权利、履行业主义务，
可选行为及其限定核对
-/
def check_b41c2e8766ba_10 : Rule :=
  ⟨"业主", .option, (some "依法"), "委托", "物业使用人行使业主权利、履行业主义务"⟩
theorem rule_b41c2e8766ba_10 (e : Evidence) :
    review check_b41c2e8766ba_10 e = .fulfilled ∨ review check_b41c2e8766ba_10 e = .exercised ∨
      review check_b41c2e8766ba_10 e = .prohibited ↔ occurred check_b41c2e8766ba_10 e :=
  event_iff check_b41c2e8766ba_10 e
example : tests check_b41c2e8766ba_10 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第五十六条（节选）　专项维修资金属于业主共有，专项用于物业共有部分、共用设施设备保修期满后的维修、更新和改造，不得挪作他用。
禁止行为与对象同案核对
-/
def check_b41c2e8766ba_56 : Rule :=
  ⟨"专项维修资金属于业主共有，专项用于物业共有部分、共用设施设备保修期满后的维修、更新和改造，", .ban, none, "挪作", "他用"⟩
theorem rule_b41c2e8766ba_56 (e : Evidence) :
    review check_b41c2e8766ba_56 e = .fulfilled ∨ review check_b41c2e8766ba_56 e = .exercised ∨
      review check_b41c2e8766ba_56 e = .prohibited ↔ occurred check_b41c2e8766ba_56 e :=
  event_iff check_b41c2e8766ba_56 e
example : tests check_b41c2e8766ba_56 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第七条（节选）　勘查矿产资源应当依法取得《勘查许可证》，
正向行为及其限定核对
-/
def check_6360480652f7_7 : Rule :=
  ⟨"勘查矿产资源", .duty, (some "依法"), "取得", "《勘查许可证》"⟩
theorem rule_6360480652f7_7 (e : Evidence) :
    review check_6360480652f7_7 e = .fulfilled ∨ review check_6360480652f7_7 e = .exercised ∨
      review check_6360480652f7_7 e = .prohibited ↔ occurred check_6360480652f7_7 e :=
  event_iff check_6360480652f7_7 e
example : tests check_6360480652f7_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第三十五条（节选）　加工矿产品应当符合国家规定的加工工艺，
正向行为及其限定核对
-/
def check_6360480652f7_35 : Rule :=
  ⟨"加工矿产品", .duty, none, "符合", "国家规定的加工工艺"⟩
theorem rule_6360480652f7_35 (e : Evidence) :
    review check_6360480652f7_35 e = .fulfilled ∨ review check_6360480652f7_35 e = .exercised ∨
      review check_6360480652f7_35 e = .prohibited ↔ occurred check_6360480652f7_35 e :=
  event_iff check_6360480652f7_35 e
example : tests check_6360480652f7_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第三十五条（节选）　农业灌溉用水应当安装计量设施，
正向行为及其限定核对
-/
def check_93431f97273a_35 : Rule :=
  ⟨"农业灌溉用水", .duty, none, "安装", "计量设施"⟩
theorem rule_93431f97273a_35 (e : Evidence) :
    review check_93431f97273a_35 e = .fulfilled ∨ review check_93431f97273a_35 e = .exercised ∨
      review check_93431f97273a_35 e = .prohibited ↔ occurred check_93431f97273a_35 e :=
  event_iff check_93431f97273a_35 e
example : tests check_93431f97273a_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第四十二条（节选）　对应当纳入计划管理的用水单位，
正向行为及其限定核对
-/
def check_93431f97273a_42 : Rule :=
  ⟨"对", .duty, none, "纳入", "计划管理的用水单位"⟩
theorem rule_93431f97273a_42 (e : Evidence) :
    review check_93431f97273a_42 e = .fulfilled ∨ review check_93431f97273a_42 e = .exercised ∨
      review check_93431f97273a_42 e = .prohibited ↔ occurred check_93431f97273a_42 e :=
  event_iff check_93431f97273a_42 e
example : tests check_93431f97273a_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第三十九条（节选）　进入贾鲁河水域的船舶应当使用符合国家标准的清洁能源，
正向行为及其限定核对
-/
def check_630ed554cab9_39 : Rule :=
  ⟨"进入贾鲁河水域的船舶", .duty, none, "使用", "符合国家标准的清洁能源"⟩
theorem rule_630ed554cab9_39 (e : Evidence) :
    review check_630ed554cab9_39 e = .fulfilled ∨ review check_630ed554cab9_39 e = .exercised ∨
      review check_630ed554cab9_39 e = .prohibited ↔ occurred check_630ed554cab9_39 e :=
  event_iff check_630ed554cab9_39 e
example : tests check_630ed554cab9_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第三十条（节选）　集会、游行、示威的负责人，应当保证集会、游行、示威按照主管机关许可的事项进行，
正向行为及其限定核对
-/
def check_7acf1d803c0b_30 : Rule :=
  ⟨"集会、游行、示威的负责人，", .duty, none, "保证", "集会、游行、示威按照主管机关许可的事项进行"⟩
theorem rule_7acf1d803c0b_30 (e : Evidence) :
    review check_7acf1d803c0b_30 e = .fulfilled ∨ review check_7acf1d803c0b_30 e = .exercised ∨
      review check_7acf1d803c0b_30 e = .prohibited ↔ occurred check_7acf1d803c0b_30 e :=
  event_iff check_7acf1d803c0b_30 e
example : tests check_7acf1d803c0b_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
