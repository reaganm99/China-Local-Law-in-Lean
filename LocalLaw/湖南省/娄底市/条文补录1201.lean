import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《娄底市仙女寨区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc
原文节选
第十三条（节选）　建设活动结束后，应当及时清理场地，
及时办理
-/
def check_4f09f67f024d_13 : Rule := ⟨.time, "建设活动结束后，", "及时", "清理场地"⟩
theorem rule_4f09f67f024d_13 (e : Evidence) :
    review check_4f09f67f024d_13 e = .complete ↔ fulfilled check_4f09f67f024d_13 e :=
  complete_iff check_4f09f67f024d_13 e
example : tests check_4f09f67f024d_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
原文节选
第二十二条（节选）　森林公园管理机构应当会同文化和旅游部门对森林公园内的古寺庙、古墓塔、碑碣石刻等文物古迹和民俗风情等优秀传统文化开展普查，
会同办理
-/
def check_61a10b6a14ea_22 : Rule := ⟨.joint, "森林公园管理机构", "会同文化和旅游部门", "对森林公园内的古寺庙、古墓塔、碑碣石刻等文物古迹和民俗风情等优秀传统文化开展普查"⟩
theorem rule_61a10b6a14ea_22 (e : Evidence) :
    review check_61a10b6a14ea_22 e = .complete ↔ fulfilled check_61a10b6a14ea_22 e :=
  complete_iff check_61a10b6a14ea_22 e
example : tests check_61a10b6a14ea_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
原文节选
第三十条（节选）　森林公园管理机构应当按照有关规定对老年人、儿童、学生、现役军人、残疾人等特殊群体实行门票优惠。
依指定依据办理
-/
def check_61a10b6a14ea_30 : Rule := ⟨.basis, "森林公园管理机构", "按照有关规定", "对老年人、儿童、学生、现役军人、残疾人等特殊群体实行门票优惠"⟩
theorem rule_61a10b6a14ea_30 (e : Evidence) :
    review check_61a10b6a14ea_30 e = .complete ↔ fulfilled check_61a10b6a14ea_30 e :=
  complete_iff check_61a10b6a14ea_30 e
example : tests check_61a10b6a14ea_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文节选
第二十一条（节选）　市人民政府生态环境主管部门及其有关派出机构应当会同有关主管部门确定向孙水河流域内水体排放污染物的重点排污单位名录并向社会公布。
会同办理
-/
def check_eda45f650239_21 : Rule := ⟨.joint, "市人民政府生态环境主管部门及其有关派出机构", "会同有关主管部门", "确定向孙水河流域内水体排放污染物的重点排污单位名录并向社会公布"⟩
theorem rule_eda45f650239_21 (e : Evidence) :
    review check_eda45f650239_21 e = .complete ↔ fulfilled check_eda45f650239_21 e :=
  complete_iff check_eda45f650239_21 e
example : tests check_eda45f650239_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文节选
第二十四条（节选）　水质监测结果应当定期向社会公布。
周期办理
-/
def check_eda45f650239_24 : Rule := ⟨.period, "水质监测结果", "定期", "向社会公布"⟩
theorem rule_eda45f650239_24 (e : Evidence) :
    review check_eda45f650239_24 e = .complete ↔ fulfilled check_eda45f650239_24 e :=
  complete_iff check_eda45f650239_24 e
example : tests check_eda45f650239_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文节选
第三十四条（节选）　市人民政府水行政主管部门应当会同孙水河流域县级人民政府制定孙水河水量分配方案，
会同办理
-/
def check_eda45f650239_34 : Rule := ⟨.joint, "市人民政府水行政主管部门", "会同孙水河流域县级人民政府", "制定孙水河水量分配方案"⟩
theorem rule_eda45f650239_34 (e : Evidence) :
    review check_eda45f650239_34 e = .complete ↔ fulfilled check_eda45f650239_34 e :=
  complete_iff check_eda45f650239_34 e
example : tests check_eda45f650239_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《娄底市户外广告和招牌设置管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66f53beb326a
原文节选
第十一条（节选）　在大风、大雪、雷雨等灾害性天气来临前及发生后，设置人应当及时对户外广告和招牌设施进行安全检查，
及时办理
-/
def check_e8a57e1c866d_11 : Rule := ⟨.time, "在大风、大雪、雷雨等灾害性天气来临前及发生后，设置人", "及时", "对户外广告和招牌设施进行安全检查"⟩
theorem rule_e8a57e1c866d_11 (e : Evidence) :
    review check_e8a57e1c866d_11 e = .complete ↔ fulfilled check_e8a57e1c866d_11 e :=
  complete_iff check_e8a57e1c866d_11 e
example : tests check_e8a57e1c866d_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《娄底市户外广告和招牌设置管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66f53beb326a
原文节选
第十二条（节选）　城市管理部门和乡镇人民政府、街道办事处应当按照行业管理相关规定加强对户外广告和招牌的安全巡查，
依指定依据办理
-/
def check_e8a57e1c866d_12 : Rule := ⟨.basis, "城市管理部门和乡镇人民政府、街道办事处", "按照行业管理相关规定", "加强对户外广告和招牌的安全巡查"⟩
theorem rule_e8a57e1c866d_12 (e : Evidence) :
    review check_e8a57e1c866d_12 e = .complete ↔ fulfilled check_e8a57e1c866d_12 e :=
  complete_iff check_e8a57e1c866d_12 e
example : tests check_e8a57e1c866d_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文节选
第二十四条（节选）　市、县（市、区）精神文明建设指导委员会的办事机构应当会同相关部门设立不文明行为曝光平台。
会同办理
-/
def check_b0d5e4261d63_24 : Rule := ⟨.joint, "市、县（市、区）精神文明建设指导委员会的办事机构", "会同相关部门", "设立不文明行为曝光平台"⟩
theorem rule_b0d5e4261d63_24 (e : Evidence) :
    review check_b0d5e4261d63_24 e = .complete ↔ fulfilled check_b0d5e4261d63_24 e :=
  complete_iff check_b0d5e4261d63_24 e
example : tests check_b0d5e4261d63_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文节选
第十八条（节选）　建设活动结束后，应当及时清理场地，
及时办理
-/
def check_b65071f4cc50_18 : Rule := ⟨.time, "建设活动结束后，", "及时", "清理场地"⟩
theorem rule_b65071f4cc50_18 (e : Evidence) :
    review check_b65071f4cc50_18 e = .complete ↔ fulfilled check_b65071f4cc50_18 e :=
  complete_iff check_b65071f4cc50_18 e
example : tests check_b65071f4cc50_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文节选
第三十五条（节选）　湄江风景名胜区管理机构应当按照有关规定对老年人、现役军人、残疾人、在校学生等实行门票优惠。
依指定依据办理
-/
def check_b65071f4cc50_35 : Rule := ⟨.basis, "湄江风景名胜区管理机构", "按照有关规定", "对老年人、现役军人、残疾人、在校学生等实行门票优惠"⟩
theorem rule_b65071f4cc50_35 (e : Evidence) :
    review check_b65071f4cc50_35 e = .complete ↔ fulfilled check_b65071f4cc50_35 e :=
  complete_iff check_b65071f4cc50_35 e
example : tests check_b65071f4cc50_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《娄底市电动汽车充电设施管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301972026f44a1762
原文节选
第七条（节选）　发现险情时应当立即进行应急处置，
立即办理
-/
def check_45a106cf7647_7 : Rule := ⟨.time, "发现险情时", "立即", "进行应急处置"⟩
theorem rule_45a106cf7647_7 (e : Evidence) :
    review check_45a106cf7647_7 e = .complete ↔ fulfilled check_45a106cf7647_7 e :=
  complete_iff check_45a106cf7647_7 e
example : tests check_45a106cf7647_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第三十二条（节选）　垂钓人员应当及时清理垂钓活动产生的垃圾、废弃物。
及时办理
-/
def check_38abec50d712_32 : Rule := ⟨.time, "垂钓人员", "及时", "清理垂钓活动产生的垃圾、废弃物"⟩
theorem rule_38abec50d712_32 (e : Evidence) :
    review check_38abec50d712_32 e = .complete ↔ fulfilled check_38abec50d712_32 e :=
  complete_iff check_38abec50d712_32 e
example : tests check_38abec50d712_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
