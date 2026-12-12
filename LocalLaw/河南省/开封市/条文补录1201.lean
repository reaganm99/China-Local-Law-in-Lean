import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第二十八条（节选）　市、县（区）人民政府指定的教育主管部门应当及时接收和管理。
及时办理
-/
def check_07ae270b0e0c_28 : Rule := ⟨.time, "市、县（区）人民政府指定的教育主管部门", "及时", "接收和管理"⟩
theorem rule_07ae270b0e0c_28 (e : Evidence) :
    review check_07ae270b0e0c_28 e = .complete ↔ fulfilled check_07ae270b0e0c_28 e :=
  complete_iff check_07ae270b0e0c_28 e
example : tests check_07ae270b0e0c_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第二十九条（节选）　配建中小学校、幼儿园的建设、勘察、设计、监理、施工等单位，应当按照有关法律法规规定承担质量安全保证责任。
依指定依据办理
-/
def check_07ae270b0e0c_29 : Rule := ⟨.basis, "配建中小学校、幼儿园的建设、勘察、设计、监理、施工等单位，", "按照有关法律法规规定", "承担质量安全保证责任"⟩
theorem rule_07ae270b0e0c_29 (e : Evidence) :
    review check_07ae270b0e0c_29 e = .complete ↔ fulfilled check_07ae270b0e0c_29 e :=
  complete_iff check_07ae270b0e0c_29 e
example : tests check_07ae270b0e0c_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第十条（节选）　文物古迹、历史文化街区、古镇，应当按照国家、省、市规定的标准进行规划控制。
依指定依据办理
-/
def check_9c5f62fb3172_10 : Rule := ⟨.basis, "文物古迹、历史文化街区、古镇，", "按照国家、省、市规定的标准", "进行规划控制"⟩
theorem rule_9c5f62fb3172_10 (e : Evidence) :
    review check_9c5f62fb3172_10 e = .complete ↔ fulfilled check_9c5f62fb3172_10 e :=
  complete_iff check_9c5f62fb3172_10 e
example : tests check_9c5f62fb3172_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第三十四条（节选）　装饰装修房屋产生的建筑垃圾，业主、物业服务企业应当及时清运至市容环境卫生行政主管部门指定的场所。
及时办理
-/
def check_9c5f62fb3172_34 : Rule := ⟨.time, "装饰装修房屋产生的建筑垃圾，业主、物业服务企业", "及时", "清运至市容环境卫生行政主管部门指定的场所"⟩
theorem rule_9c5f62fb3172_34 (e : Evidence) :
    review check_9c5f62fb3172_34 e = .complete ↔ fulfilled check_9c5f62fb3172_34 e :=
  complete_iff check_9c5f62fb3172_34 e
example : tests check_9c5f62fb3172_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第十一条（节选）　市、县城乡规划行政主管部门应当会同城市绿化行政主管部门根据城市绿地系统规划、控制性详细规划和城市绿化的现状，
会同办理
-/
def check_025ff1eca78b_11 : Rule := ⟨.joint, "市、县城乡规划行政主管部门", "会同城市绿化行政主管部门", "根据城市绿地系统规划、控制性详细规划和城市绿化的现状"⟩
theorem rule_025ff1eca78b_11 (e : Evidence) :
    review check_025ff1eca78b_11 e = .complete ↔ fulfilled check_025ff1eca78b_11 e :=
  complete_iff check_025ff1eca78b_11 e
example : tests check_025ff1eca78b_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第二十一条（节选）　市、县（区）城市绿化行政主管部门应当按照国家、省、市有关规定对城市绿化工程质量实施监督。
依指定依据办理
-/
def check_025ff1eca78b_21 : Rule := ⟨.basis, "市、县（区）城市绿化行政主管部门", "按照国家、省、市有关规定", "对城市绿化工程质量实施监督"⟩
theorem rule_025ff1eca78b_21 (e : Evidence) :
    review check_025ff1eca78b_21 e = .complete ↔ fulfilled check_025ff1eca78b_21 e :=
  complete_iff check_025ff1eca78b_21 e
example : tests check_025ff1eca78b_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第二十条（节选）　市、县、区人民政府民政部门应当会同市场监管部门建立老年助餐服务质量评价和监督制度。
会同办理
-/
def check_31f37b2dcf2a_20 : Rule := ⟨.joint, "市、县、区人民政府民政部门", "会同市场监管部门", "建立老年助餐服务质量评价和监督制度"⟩
theorem rule_31f37b2dcf2a_20 (e : Evidence) :
    review check_31f37b2dcf2a_20 e = .complete ↔ fulfilled check_31f37b2dcf2a_20 e :=
  complete_iff check_31f37b2dcf2a_20 e
example : tests check_31f37b2dcf2a_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第二十五条（节选）　市、县、区人民政府民政部门应当根据相关规定制定政府购买养老服务目录，
依指定依据办理
-/
def check_31f37b2dcf2a_25 : Rule := ⟨.basis, "市、县、区人民政府民政部门", "根据相关规定", "制定政府购买养老服务目录"⟩
theorem rule_31f37b2dcf2a_25 (e : Evidence) :
    review check_31f37b2dcf2a_25 e = .complete ↔ fulfilled check_31f37b2dcf2a_25 e :=
  complete_iff check_31f37b2dcf2a_25 e
example : tests check_31f37b2dcf2a_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文节选
第三十四条（节选）　重点扬尘污染源责任单位应当向社会公开其排放扬尘污染物的种类、排放浓度和排放量，
社会公开
-/
def check_c89daa6b24a1_34 : Rule := ⟨.publicNotice, "重点扬尘污染源责任单位", "向社会", "公开其排放扬尘污染物的种类、排放浓度和排放量"⟩
theorem rule_c89daa6b24a1_34 (e : Evidence) :
    review check_c89daa6b24a1_34 e = .complete ↔ fulfilled check_c89daa6b24a1_34 e :=
  complete_iff check_c89daa6b24a1_34 e
example : tests check_c89daa6b24a1_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文节选
第十一条（节选）　历史文化名城和历史文化街区、名镇、名村所在地的市、县(区)人民政府，应当及时组织编制专门的历史文化名城和历史文化街区、村镇保护规划，
及时办理
-/
def check_fa2ed1f8c149_11 : Rule := ⟨.time, "历史文化名城和历史文化街区、名镇、名村所在地的市、县(区)人民政府，", "及时", "组织编制专门的历史文化名城和历史文化街区、村镇保护规划"⟩
theorem rule_fa2ed1f8c149_11 (e : Evidence) :
    review check_fa2ed1f8c149_11 e = .complete ↔ fulfilled check_fa2ed1f8c149_11 e :=
  complete_iff check_fa2ed1f8c149_11 e
example : tests check_fa2ed1f8c149_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第二十一条（节选）　在河湖管理范围和堤防安全保护区内依法修建的非河湖工程建筑物及其他设施，其产权单位或者管理单位应当定期检查、维护，
周期办理
-/
def check_f8defeea56dd_21 : Rule := ⟨.period, "在河湖管理范围和堤防安全保护区内依法修建的非河湖工程建筑物及其他设施，其产权单位或者管理单位", "定期", "检查、维护"⟩
theorem rule_f8defeea56dd_21 (e : Evidence) :
    review check_f8defeea56dd_21 e = .complete ↔ fulfilled check_f8defeea56dd_21 e :=
  complete_iff check_f8defeea56dd_21 e
example : tests check_f8defeea56dd_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
