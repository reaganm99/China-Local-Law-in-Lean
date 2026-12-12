import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第三十六条（节选）　市人民代表大会有关的专门委员会收到市人民政府提交的地方性法规案，在审议前，应当开展下列工作：（一）听取法规起草情况的汇报；（二）围绕法规草案主要内容开展调查研究；（三）采取座谈会、论证会、听证会等多种形式听取有关基层和相关利益群体代表、部门、人民团体、专家、市人大代表、基层立法联系点和社会有关方面的意见；（四）其他应当开展的相关工作。
清单义务适用
-/
def check_b6c931c2d55c_36 : Rule := ⟨.duty, "市人民代表大会有关的专门委员会收到市人民政府提交的地方性法规案，在审议前，应当开展下列工作：", ["听取法规起草情况的汇报", "围绕法规草案主要内容开展调查研究", "采取座谈会、论证会、听证会等多种形式听取有关基层和相关利益群体代表、部门、人民团体、专家、市人大代表、基层立法联系点和社会有关方面的意见", "其他应当开展的相关工作"]⟩
theorem rule_b6c931c2d55c_36 (e : Evidence) (k : Nat) (s : String)
    (h : check_b6c931c2d55c_36.items[k]? = some s) (a : eligible e s) :
    review check_b6c931c2d55c_36 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b6c931c2d55c_36 e k s h a
example : tests check_b6c931c2d55c_36 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第三十二条（节选）　不得实施下列损害城市园林绿化的行为：（一）在树上刻划、打钉，剥、削树皮和挖树根；（二）在绿地内取土、焚烧、摆摊设点，停放车辆，堆放物品、设置广告牌，倾倒垃圾、热水、油污、酸碱性物质等妨害植物正常生长；（三）在绿地养殖禽畜、放牧、种菜；（四）擅自引进、释放或者丢弃外来物种；（五）其他损害城市园林绿化的行为。
清单禁止适用
-/
def check_861956b7227f_32 : Rule := ⟨.prohibition, "不得实施下列损害城市园林绿化的行为：", ["在树上刻划、打钉，剥、削树皮和挖树根", "在绿地内取土、焚烧、摆摊设点，停放车辆，堆放物品、设置广告牌，倾倒垃圾、热水、油污、酸碱性物质等妨害植物正常生长", "在绿地养殖禽畜、放牧、种菜", "擅自引进、释放或者丢弃外来物种", "其他损害城市园林绿化的行为"]⟩
theorem rule_861956b7227f_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_861956b7227f_32.items[k]? = some s) (a : eligible e s) :
    review check_861956b7227f_32 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_861956b7227f_32 e k s h a
example : tests check_861956b7227f_32 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第四十五条（节选）　从事环境卫生作业服务的单位和企业应当履行以下义务：（一）遵守环境卫生作业服务规范，符合城市环境卫生质量标准；（二）按照市容环境卫生主管部门规定的时间进行环卫作业，避开高峰时段，减少对道路交通和市民生产、生活的影响；（三）从事垃圾处置的单位应当委托具有资质的机构，定期对水、大气、土壤等影响环境因素进行监测，对垃圾处置设施的性能和环保指标进行检测评价，并向市容环境卫生主管部门报告检测、评价结果，配合市容环境卫生主管部门定期对其检测、评价结果进行复查。
清单义务适用
-/
def check_76ff025e8a28_45 : Rule := ⟨.duty, "从事环境卫生作业服务的单位和企业应当履行以下义务：", ["遵守环境卫生作业服务规范，符合城市环境卫生质量标准", "按照市容环境卫生主管部门规定的时间进行环卫作业，避开高峰时段，减少对道路交通和市民生产、生活的影响", "从事垃圾处置的单位应当委托具有资质的机构，定期对水、大气、土壤等影响环境因素进行监测，对垃圾处置设施的性能和环保指标进行检测评价，并向市容环境卫生主管部门报告检测、评价结果，配合市容环境卫生主管部门定期对其检测、评价结果进行复查"]⟩
theorem rule_76ff025e8a28_45 (e : Evidence) (k : Nat) (s : String)
    (h : check_76ff025e8a28_45.items[k]? = some s) (a : eligible e s) :
    review check_76ff025e8a28_45 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_76ff025e8a28_45 e k s h a
example : tests check_76ff025e8a28_45 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第十一条（节选）　海绵城市建设应当达到以下要求：（一）雨水年径流总量控制率符合规划要求，雨水积存蓄滞和收集利用能力提高；（二）雨污实现分流，径流污染、合流制污水溢流污染有效控制，消除城区黑臭水体；（三）城市防洪排涝能力提升、设施逐步完善、城市路面积水和易涝点基本消除；（四）自然河流、湖泊、湿地等水生态系统得到保护，受破坏的水生态系统得到修复，热岛效应缓解；（五）其他符合海绵城市建设的相关要求。
清单义务适用
-/
def check_f0810309e45a_11 : Rule := ⟨.duty, "海绵城市建设应当达到以下要求：", ["雨水年径流总量控制率符合规划要求，雨水积存蓄滞和收集利用能力提高", "雨污实现分流，径流污染、合流制污水溢流污染有效控制，消除城区黑臭水体", "城市防洪排涝能力提升、设施逐步完善、城市路面积水和易涝点基本消除", "自然河流、湖泊、湿地等水生态系统得到保护，受破坏的水生态系统得到修复，热岛效应缓解", "其他符合海绵城市建设的相关要求"]⟩
theorem rule_f0810309e45a_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_f0810309e45a_11.items[k]? = some s) (a : eligible e s) :
    review check_f0810309e45a_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f0810309e45a_11 e k s h a
example : tests check_f0810309e45a_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
