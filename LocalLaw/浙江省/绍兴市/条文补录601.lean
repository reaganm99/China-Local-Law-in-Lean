import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第二十三条（节选）　确需新建驳岸、水埠、码头、桥梁的，应当体现传统特色，并具备水上交通、景观游览、安全救生等配套功能。
条件下的两项义务
-/
def check_d94837381a7b_23 : Branch := ⟨.dd, "确需新建驳岸、水埠、码头、桥梁的", "", "体现传统特色", "具备水上交通、景观游览、安全救生等配套功能"⟩
theorem rule_d94837381a7b_23 (e) :
    evaluate check_d94837381a7b_23 e = .opposed ↔ Violated check_d94837381a7b_23 e :=
  conflict_iff _ _
example : tests check_d94837381a7b_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文节选
第十八条（节选）　任何单位和个人不得擅自迁移、拆除属于名人文化资源的故居、旧居、旧址、代表性建筑、纪念设施或者场所等，不得擅自在遗址原址重建。
两项禁止
-/
def check_2a953d9968cd_18 : Branch := ⟨.bb, "", "任何单位和个人", "擅自迁移、拆除属于名人文化资源的故居、旧居、旧址、代表性建筑、纪念设施或者场所等", "擅自在遗址原址重建"⟩
theorem rule_2a953d9968cd_18 (e) :
    evaluate check_2a953d9968cd_18 e = .opposed ↔ Violated check_2a953d9968cd_18 e :=
  conflict_iff _ _
example : tests check_2a953d9968cd_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第十三条（节选）　建设单位应当严格执行，不得任意压缩。
义务与禁止
-/
def check_1cd8e404c84f_13 : Branch := ⟨.db, "", "建设单位", "严格执行", "任意压缩"⟩
theorem rule_1cd8e404c84f_13 (e) :
    evaluate check_1cd8e404c84f_13 e = .opposed ↔ Violated check_1cd8e404c84f_13 e :=
  conflict_iff _ _
example : tests check_1cd8e404c84f_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文节选
第二十一条（节选）　依法由交通运输、质量技术监督等相关部门处理的，应当及时移交。
分句条件义务
-/
def check_94a8a79196ed_21 : Branch := ⟨.d, "依法由交通运输、质量技术监督等相关部门处理的", "", "及时移交", ""⟩
theorem rule_94a8a79196ed_21 (e) :
    evaluate check_94a8a79196ed_21 e = .opposed ↔ Violated check_94a8a79196ed_21 e :=
  conflict_iff _ _
example : tests check_94a8a79196ed_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文节选
第二十三条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_94a8a79196ed_23 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_94a8a79196ed_23 (e) :
    evaluate check_94a8a79196ed_23 e = .opposed ↔ Violated check_94a8a79196ed_23 e :=
  conflict_iff _ _
example : tests check_94a8a79196ed_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文节选
第二十四条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染。
条件下的两项义务
-/
def check_94a8a79196ed_24 : Branch := ⟨.dd, "不能密闭的", "", "设置不低于堆放物高度的严密围挡", "采取有效覆盖措施防治扬尘污染"⟩
theorem rule_94a8a79196ed_24 (e) :
    evaluate check_94a8a79196ed_24 e = .opposed ↔ Violated check_94a8a79196ed_24 e :=
  conflict_iff _ _
example : tests check_94a8a79196ed_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绍兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437
原文节选
第十一条（节选）　大运河世界文化遗产核心区、缓冲区内的非国有的不可移动文物和历史建筑需要修缮的，市、区人民政府应当按照规定的标准对保护责任人给予补助；
分句条件义务
-/
def check_635aa00eeb3c_11 : Branch := ⟨.d, "大运河世界文化遗产核心区、缓冲区内的非国有的不可移动文物和历史建筑需要修缮的", "市、区人民政府", "按照规定的标准对保护责任人给予补助", ""⟩
theorem rule_635aa00eeb3c_11 (e) :
    evaluate check_635aa00eeb3c_11 e = .opposed ↔ Violated check_635aa00eeb3c_11 e :=
  conflict_iff _ _
example : tests check_635aa00eeb3c_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绍兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437
原文节选
第十二条（节选）　符合世界文化遗产条件的，应当依照相关要求和程序申报补充列入大运河世界文化遗产。
分句条件义务
-/
def check_635aa00eeb3c_12 : Branch := ⟨.d, "符合世界文化遗产条件的", "", "依照相关要求和程序申报补充列入大运河世界文化遗产", ""⟩
theorem rule_635aa00eeb3c_12 (e) :
    evaluate check_635aa00eeb3c_12 e = .opposed ↔ Violated check_635aa00eeb3c_12 e :=
  conflict_iff _ _
example : tests check_635aa00eeb3c_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第九条（节选）　未达到标准的，县（市、区）人民政府应当通过新建、改建、扩建、购置、置换、租赁等方式配置到位。
分句条件义务
-/
def check_289913d1a614_9 : Branch := ⟨.d, "未达到标准的", "县（市、区）人民政府", "通过新建、改建、扩建、购置、置换、租赁等方式配置到位", ""⟩
theorem rule_289913d1a614_9 (e) :
    evaluate check_289913d1a614_9 e = .opposed ↔ Violated check_289913d1a614_9 e :=
  conflict_iff _ _
example : tests check_289913d1a614_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第十二条（节选）　调整属于国有资产的公共服务设施或者城乡社区公共资源用途的，应当依法优先用于养老服务。
分句条件义务
-/
def check_289913d1a614_12 : Branch := ⟨.d, "调整属于国有资产的公共服务设施或者城乡社区公共资源用途的", "", "依法优先用于养老服务", ""⟩
theorem rule_289913d1a614_12 (e) :
    evaluate check_289913d1a614_12 e = .opposed ↔ Violated check_289913d1a614_12 e :=
  conflict_iff _ _
example : tests check_289913d1a614_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第十七条（节选）　患有影响老年人身体健康疾病的，不得从事老年人照护、餐饮等相关服务。
分句条件禁止
-/
def check_289913d1a614_17 : Branch := ⟨.b, "患有影响老年人身体健康疾病的", "", "从事老年人照护、餐饮等相关服务", ""⟩
theorem rule_289913d1a614_17 (e) :
    evaluate check_289913d1a614_17 e = .opposed ↔ Violated check_289913d1a614_17 e :=
  conflict_iff _ _
example : tests check_289913d1a614_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第十一条（节选）　在限养区外饲养烈性犬、大型犬的，应当圈（拴）养，不得出户遛犬；
条件下的义务与禁止
-/
def check_77715e9478cf_11 : Branch := ⟨.db, "在限养区外饲养烈性犬、大型犬的", "", "圈（拴）养", "出户遛犬"⟩
theorem rule_77715e9478cf_11 (e) :
    evaluate check_77715e9478cf_11 e = .opposed ↔ Violated check_77715e9478cf_11 e :=
  conflict_iff _ _
example : tests check_77715e9478cf_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第二十五条（节选）　市政供水管网覆盖区域内的村庄且符合消防技术要求的，应当配置室外消火栓；
分句条件义务
-/
def check_bdb1d17e94fa_25 : Branch := ⟨.d, "市政供水管网覆盖区域内的村庄且符合消防技术要求的", "", "配置室外消火栓", ""⟩
theorem rule_bdb1d17e94fa_25 (e) :
    evaluate check_bdb1d17e94fa_25 e = .opposed ↔ Violated check_bdb1d17e94fa_25 e :=
  conflict_iff _ _
example : tests check_bdb1d17e94fa_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第十条（节选）　批准延续的，应当重新核定取水许可量，并核发新的取水许可证；
条件下的两项义务
-/
def check_28af1bb4ab61_10 : Branch := ⟨.dd, "批准延续的", "", "重新核定取水许可量", "核发新的取水许可证"⟩
theorem rule_28af1bb4ab61_10 (e) :
    evaluate check_28af1bb4ab61_10 e = .opposed ↔ Violated check_28af1bb4ab61_10 e :=
  conflict_iff _ _
example : tests check_28af1bb4ab61_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第二十条（节选）　劝阻、制止无效的，应当及时向住房和城乡建设行政主管部门或者城市管理部门报告。
分句条件义务
-/
def check_28af1bb4ab61_20 : Branch := ⟨.d, "劝阻、制止无效的", "", "及时向住房和城乡建设行政主管部门或者城市管理部门报告", ""⟩
theorem rule_28af1bb4ab61_20 (e) :
    evaluate check_28af1bb4ab61_20 e = .opposed ↔ Violated check_28af1bb4ab61_20 e :=
  conflict_iff _ _
example : tests check_28af1bb4ab61_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文节选
第十条（节选）　浙东唐诗之路文化资源保护利用规划经批准公布后，应当严格执行，不得擅自修改；
条件下的义务与禁止
-/
def check_4f57cfc90048_10 : Branch := ⟨.db, "浙东唐诗之路文化资源保护利用规划经批准公布后", "", "严格执行", "擅自修改"⟩
theorem rule_4f57cfc90048_10 (e) :
    evaluate check_4f57cfc90048_10 e = .opposed ↔ Violated check_4f57cfc90048_10 e :=
  conflict_iff _ _
example : tests check_4f57cfc90048_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第二十九条（节选）　设置在住宅楼内的，应当具有独立通道。
分句条件义务
-/
def check_c234ef54cf3c_29 : Branch := ⟨.d, "设置在住宅楼内的", "", "具有独立通道", ""⟩
theorem rule_c234ef54cf3c_29 (e) :
    evaluate check_c234ef54cf3c_29 e = .opposed ↔ Violated check_c234ef54cf3c_29 e :=
  conflict_iff _ _
example : tests check_c234ef54cf3c_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第四十四条（节选）　业主或者物业使用人在房屋装饰装修开工前，应当将装饰装修方案报送物业服务人；
分句条件义务
-/
def check_c234ef54cf3c_44 : Branch := ⟨.d, "业主或者物业使用人在房屋装饰装修开工前", "", "将装饰装修方案报送物业服务人", ""⟩
theorem rule_c234ef54cf3c_44 (e) :
    evaluate check_c234ef54cf3c_44 e = .opposed ↔ Violated check_c234ef54cf3c_44 e :=
  conflict_iff _ _
example : tests check_c234ef54cf3c_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第五十条（节选）　利用物业共用部位、共用设施设备进行经营活动的，应当经业主依法共同决定；
分句条件义务
-/
def check_c234ef54cf3c_50 : Branch := ⟨.d, "利用物业共用部位、共用设施设备进行经营活动的", "", "经业主依法共同决定", ""⟩
theorem rule_c234ef54cf3c_50 (e) :
    evaluate check_c234ef54cf3c_50 e = .opposed ↔ Violated check_c234ef54cf3c_50 e :=
  conflict_iff _ _
example : tests check_c234ef54cf3c_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
