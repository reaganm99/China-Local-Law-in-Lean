import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文节选
第十四条（节选）　确因传统村落的保护需要，无法按照标准和规范设置的，县（市、区）人民政府消防救援机构应当会同同级住房城乡建设主管部门根据传统村落的实际情况制定消防安全保障方案。
会同办理
-/
def check_da5f5b2408cd_14 : Rule := ⟨.joint, "确因传统村落的保护需要，无法按照标准和规范设置的，县（市、区）人民政府消防救援机构", "会同同级住房城乡建设主管部门", "根据传统村落的实际情况制定消防安全保障方案"⟩
theorem rule_da5f5b2408cd_14 (e : Evidence) :
    review check_da5f5b2408cd_14 e = .complete ↔ fulfilled check_da5f5b2408cd_14 e :=
  complete_iff check_da5f5b2408cd_14 e
example : tests check_da5f5b2408cd_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第十六条（节选）　县（市、区）人民政府住房和城乡建设主管部门应当无偿提供农房设计图集供村民选用。
无偿办理
-/
def check_3b9c2e28eaf3_16 : Rule := ⟨.free, "县（市、区）人民政府住房和城乡建设主管部门", "无偿", "提供农房设计图集供村民选用"⟩
theorem rule_3b9c2e28eaf3_16 (e : Evidence) :
    review check_3b9c2e28eaf3_16 e = .complete ↔ fulfilled check_3b9c2e28eaf3_16 e :=
  complete_iff check_3b9c2e28eaf3_16 e
example : tests check_3b9c2e28eaf3_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《韶关市农村消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808
原文节选
第十条（节选）　对在农村消防工作中有突出贡献的单位和个人，应当按照国家有关规定给予表彰和奖励。
依指定依据办理
-/
def check_61f57272cf02_10 : Rule := ⟨.basis, "对在农村消防工作中有突出贡献的单位和个人，", "按照国家有关规定", "给予表彰和奖励"⟩
theorem rule_61f57272cf02_10 (e : Evidence) :
    review check_61f57272cf02_10 e = .complete ↔ fulfilled check_61f57272cf02_10 e :=
  complete_iff check_61f57272cf02_10 e
example : tests check_61f57272cf02_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《韶关市农村消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808
原文节选
第二十二条（节选）　农村发生火灾，所在村（居）应当及时组织疏散人员，
及时办理
-/
def check_61f57272cf02_22 : Rule := ⟨.time, "农村发生火灾，所在村（居）", "及时", "组织疏散人员"⟩
theorem rule_61f57272cf02_22 (e : Evidence) :
    review check_61f57272cf02_22 e = .complete ↔ fulfilled check_61f57272cf02_22 e :=
  complete_iff check_61f57272cf02_22 e
example : tests check_61f57272cf02_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第五十七条（节选）　地方性法规公布后，其文本以及草案的说明、审议结果报告等，应当及时在市人民代表大会常务委员会公报、韶关人大网和《韶关日报》上刊载，
及时办理
-/
def check_a8ca1805338b_57 : Rule := ⟨.time, "地方性法规公布后，其文本以及草案的说明、审议结果报告等，", "及时", "在市人民代表大会常务委员会公报、韶关人大网和《韶关日报》上刊载"⟩
theorem rule_a8ca1805338b_57 (e : Evidence) :
    review check_a8ca1805338b_57 e = .complete ↔ fulfilled check_a8ca1805338b_57 e :=
  complete_iff check_a8ca1805338b_57 e
example : tests check_a8ca1805338b_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文节选
第七条（节选）　城市园林绿化行政主管部门应当向社会公布投诉、举报方式，
社会公开
-/
def check_381d4f5ef043_7 : Rule := ⟨.publicNotice, "城市园林绿化行政主管部门", "向社会", "公布投诉、举报方式"⟩
theorem rule_381d4f5ef043_7 (e : Evidence) :
    review check_381d4f5ef043_7 e = .complete ↔ fulfilled check_381d4f5ef043_7 e :=
  complete_iff check_381d4f5ef043_7 e
example : tests check_381d4f5ef043_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文节选
第二十三条（节选）　政府投资建设的城市绿地应当免费向公众开放。
免费办理
-/
def check_381d4f5ef043_23 : Rule := ⟨.free, "政府投资建设的城市绿地", "免费", "向公众开放"⟩
theorem rule_381d4f5ef043_23 (e : Evidence) :
    review check_381d4f5ef043_23 e = .complete ↔ fulfilled check_381d4f5ef043_23 e :=
  complete_iff check_381d4f5ef043_23 e
example : tests check_381d4f5ef043_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文节选
第九条（节选）　接到举报的部门应当及时处理并对举报人的相关信息予以保密；
及时办理
-/
def check_48c968b262ab_9 : Rule := ⟨.time, "接到举报的部门", "及时", "处理并对举报人的相关信息予以保密"⟩
theorem rule_48c968b262ab_9 (e : Evidence) :
    review check_48c968b262ab_9 e = .complete ↔ fulfilled check_48c968b262ab_9 e :=
  complete_iff check_48c968b262ab_9 e
example : tests check_48c968b262ab_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文节选
第十六条（节选）　城市居民自建、装饰装修房屋产生的建筑垃圾，应当及时清运至社区建筑垃圾收集点或者交由建筑垃圾运输企业按规定处理。
及时办理
-/
def check_48c968b262ab_16 : Rule := ⟨.time, "城市居民自建、装饰装修房屋产生的建筑垃圾，", "及时", "清运至社区建筑垃圾收集点或者交由建筑垃圾运输企业按规定处理"⟩
theorem rule_48c968b262ab_16 (e : Evidence) :
    review check_48c968b262ab_16 e = .complete ↔ fulfilled check_48c968b262ab_16 e :=
  complete_iff check_48c968b262ab_16 e
example : tests check_48c968b262ab_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文节选
第二十四条（节选）　经资源化综合利用后的建筑垃圾，应当按照环境保护规定的要求进行处理。
依指定依据办理
-/
def check_48c968b262ab_24 : Rule := ⟨.basis, "经资源化综合利用后的建筑垃圾，", "按照环境保护规定的要求", "进行处理"⟩
theorem rule_48c968b262ab_24 (e : Evidence) :
    review check_48c968b262ab_24 e = .complete ↔ fulfilled check_48c968b262ab_24 e :=
  complete_iff check_48c968b262ab_24 e
example : tests check_48c968b262ab_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文节选
第二十八条（节选）　市、县（市）人民政府环境卫生主管部门应当会同有关部门建立建筑垃圾监督管理信息共享平台，
会同办理
-/
def check_48c968b262ab_28 : Rule := ⟨.joint, "市、县（市）人民政府环境卫生主管部门", "会同有关部门", "建立建筑垃圾监督管理信息共享平台"⟩
theorem rule_48c968b262ab_28 (e : Evidence) :
    review check_48c968b262ab_28 e = .complete ↔ fulfilled check_48c968b262ab_28 e :=
  complete_iff check_48c968b262ab_28 e
example : tests check_48c968b262ab_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第二十九条（节选）　市精神文明建设工作机构应当定期对重点不文明行为治理工作进行评估，
周期办理
-/
def check_f2c5ccbe066d_29 : Rule := ⟨.period, "市精神文明建设工作机构", "定期", "对重点不文明行为治理工作进行评估"⟩
theorem rule_f2c5ccbe066d_29 (e : Evidence) :
    review check_f2c5ccbe066d_29 e = .complete ↔ fulfilled check_f2c5ccbe066d_29 e :=
  complete_iff check_f2c5ccbe066d_29 e
example : tests check_f2c5ccbe066d_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《韶关市烟花爆竹燃放安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686069dd7715a8
原文节选
第十一条（节选）　市、县(市、区)公安、安全生产监督管理部门应当向社会公布举报电话、电子邮箱等，
社会公开
-/
def check_394524b89665_11 : Rule := ⟨.publicNotice, "市、县(市、区)公安、安全生产监督管理部门", "向社会", "公布举报电话、电子邮箱等"⟩
theorem rule_394524b89665_11 (e : Evidence) :
    review check_394524b89665_11 e = .complete ↔ fulfilled check_394524b89665_11 e :=
  complete_iff check_394524b89665_11 e
example : tests check_394524b89665_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文节选
第二十七条（节选）　任何单位和个人发现燃气安全隐患以及危害燃气设施安全等情况，应当立即告知燃气经营者，
立即办理
-/
def check_696130ab9e2d_27 : Rule := ⟨.time, "任何单位和个人发现燃气安全隐患以及危害燃气设施安全等情况，", "立即", "告知燃气经营者"⟩
theorem rule_696130ab9e2d_27 (e : Evidence) :
    review check_696130ab9e2d_27 e = .complete ↔ fulfilled check_696130ab9e2d_27 e :=
  complete_iff check_696130ab9e2d_27 e
example : tests check_696130ab9e2d_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文节选
第二十八条（节选）　市、县（市、区）燃气主管部门应当会同同级相关部门制定燃气安全事故应急预案和储备燃气使用应急预案，
会同办理
-/
def check_696130ab9e2d_28 : Rule := ⟨.joint, "市、县（市、区）燃气主管部门", "会同同级相关部门", "制定燃气安全事故应急预案和储备燃气使用应急预案"⟩
theorem rule_696130ab9e2d_28 (e : Evidence) :
    review check_696130ab9e2d_28 e = .complete ↔ fulfilled check_696130ab9e2d_28 e :=
  complete_iff check_696130ab9e2d_28 e
example : tests check_696130ab9e2d_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文节选
第三十条（节选）　燃气经营者在燃气安全事故发生后，应当立即启动燃气安全事故应急预案，
立即办理
-/
def check_696130ab9e2d_30 : Rule := ⟨.time, "燃气经营者在燃气安全事故发生后，", "立即", "启动燃气安全事故应急预案"⟩
theorem rule_696130ab9e2d_30 (e : Evidence) :
    review check_696130ab9e2d_30 e = .complete ↔ fulfilled check_696130ab9e2d_30 e :=
  complete_iff check_696130ab9e2d_30 e
example : tests check_696130ab9e2d_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
