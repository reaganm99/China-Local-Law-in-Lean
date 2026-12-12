import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文节选
第二十九条（节选）　畜禽养殖专业户应当及时收集、贮存、清运畜禽养殖废弃物，
及时办理
-/
def check_ac4e1145cbad_29 : Rule := ⟨.time, "畜禽养殖专业户", "及时", "收集、贮存、清运畜禽养殖废弃物"⟩
theorem rule_ac4e1145cbad_29 (e : Evidence) :
    review check_ac4e1145cbad_29 e = .complete ↔ fulfilled check_ac4e1145cbad_29 e :=
  complete_iff check_ac4e1145cbad_29 e
example : tests check_ac4e1145cbad_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《荆门市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04767a83f0452
原文节选
第六条（节选）　市城市管理主管部门应当根据相关规定制定建筑垃圾分类标准，
依指定依据办理
-/
def check_7d02ce5c07da_6 : Rule := ⟨.basis, "市城市管理主管部门", "根据相关规定", "制定建筑垃圾分类标准"⟩
theorem rule_7d02ce5c07da_6 (e : Evidence) :
    review check_7d02ce5c07da_6 e = .complete ↔ fulfilled check_7d02ce5c07da_6 e :=
  complete_iff check_7d02ce5c07da_6 e
example : tests check_7d02ce5c07da_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第九条（节选）　劝阻无效的，物业服务企业应当及时报告有关主管部门，
及时办理
-/
def check_0369012b6af4_9 : Rule := ⟨.time, "劝阻无效的，物业服务企业", "及时", "报告有关主管部门"⟩
theorem rule_0369012b6af4_9 (e : Evidence) :
    review check_0369012b6af4_9 e = .complete ↔ fulfilled check_0369012b6af4_9 e :=
  complete_iff check_0369012b6af4_9 e
example : tests check_0369012b6af4_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第三十五条（节选）　交通信号灯、交通标志、交通标线、护栏等安全设施应当及时维护更新。
及时办理
-/
def check_0369012b6af4_35 : Rule := ⟨.time, "交通信号灯、交通标志、交通标线、护栏等安全设施", "及时", "维护更新"⟩
theorem rule_0369012b6af4_35 (e : Evidence) :
    review check_0369012b6af4_35 e = .complete ↔ fulfilled check_0369012b6af4_35 e :=
  complete_iff check_0369012b6af4_35 e
example : tests check_0369012b6af4_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第二十九条（节选）　对符合见义勇为条件的人员，应当及时依法给予认定、奖励和保障。
及时办理
-/
def check_9d27e3a0d5f8_29 : Rule := ⟨.time, "对符合见义勇为条件的人员，", "及时", "依法给予认定、奖励和保障"⟩
theorem rule_9d27e3a0d5f8_29 (e : Evidence) :
    review check_9d27e3a0d5f8_29 e = .complete ↔ fulfilled check_9d27e3a0d5f8_29 e :=
  complete_iff check_9d27e3a0d5f8_29 e
example : tests check_9d27e3a0d5f8_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第三十九条（节选）　市精神文明建设指导委员会办事机构应当会同有关单位制定文明行为记录制度，
会同办理
-/
def check_9d27e3a0d5f8_39 : Rule := ⟨.joint, "市精神文明建设指导委员会办事机构", "会同有关单位", "制定文明行为记录制度"⟩
theorem rule_9d27e3a0d5f8_39 (e : Evidence) :
    review check_9d27e3a0d5f8_39 e = .complete ↔ fulfilled check_9d27e3a0d5f8_39 e :=
  complete_iff check_9d27e3a0d5f8_39 e
example : tests check_9d27e3a0d5f8_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第四十二条（节选）　县级以上精神文明建设指导委员会办事机构应当定期对负有文明行为促进工作职责的单位开展文明行为促进工作情况进行考核。
周期办理
-/
def check_9d27e3a0d5f8_42 : Rule := ⟨.period, "县级以上精神文明建设指导委员会办事机构", "定期", "对负有文明行为促进工作职责的单位开展文明行为促进工作情况进行考核"⟩
theorem rule_9d27e3a0d5f8_42 (e : Evidence) :
    review check_9d27e3a0d5f8_42 e = .complete ↔ fulfilled check_9d27e3a0d5f8_42 e :=
  complete_iff check_9d27e3a0d5f8_42 e
example : tests check_9d27e3a0d5f8_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文节选
第十四条（节选）　市住房和城乡建设主管部门应当会同市场监督管理主管部门制定住宅装饰装修合同示范文本，
会同办理
-/
def check_b688ea95188a_14 : Rule := ⟨.joint, "市住房和城乡建设主管部门", "会同市场监督管理主管部门", "制定住宅装饰装修合同示范文本"⟩
theorem rule_b688ea95188a_14 (e : Evidence) :
    review check_b688ea95188a_14 e = .complete ↔ fulfilled check_b688ea95188a_14 e :=
  complete_iff check_b688ea95188a_14 e
example : tests check_b688ea95188a_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文节选
第二十二条（节选）　公共建筑装饰装修工程开工前，装饰装修人应当按照相关法律、法规的规定办理施工许可。
依指定依据办理
-/
def check_b688ea95188a_22 : Rule := ⟨.basis, "公共建筑装饰装修工程开工前，装饰装修人", "按照相关法律、法规的规定", "办理施工许可"⟩
theorem rule_b688ea95188a_22 (e : Evidence) :
    review check_b688ea95188a_22 e = .complete ↔ fulfilled check_b688ea95188a_22 e :=
  complete_iff check_b688ea95188a_22 e
example : tests check_b688ea95188a_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第二十二条（节选）　县级以上人民政府生态环境主管部门应当会同相关部门对沮漳河流域入河排污口进行排查、溯源和监测，
会同办理
-/
def check_ba0116bd5c90_22 : Rule := ⟨.joint, "县级以上人民政府生态环境主管部门", "会同相关部门", "对沮漳河流域入河排污口进行排查、溯源和监测"⟩
theorem rule_ba0116bd5c90_22 (e : Evidence) :
    review check_ba0116bd5c90_22 e = .complete ↔ fulfilled check_ba0116bd5c90_22 e :=
  complete_iff check_ba0116bd5c90_22 e
example : tests check_ba0116bd5c90_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第五十二条（节选）　县级以上人民政府应当定期向本级人民代表大会常务委员会报告沮漳河流域保护工作情况，
周期办理
-/
def check_ba0116bd5c90_52 : Rule := ⟨.period, "县级以上人民政府", "定期", "向本级人民代表大会常务委员会报告沮漳河流域保护工作情况"⟩
theorem rule_ba0116bd5c90_52 (e : Evidence) :
    review check_ba0116bd5c90_52 e = .complete ↔ fulfilled check_ba0116bd5c90_52 e :=
  complete_iff check_ba0116bd5c90_52 e
example : tests check_ba0116bd5c90_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《荆门市苏家垄遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb305019e06d95e873d83
原文节选
第十二条（节选）　建设工程设计方案应当依照有关法律、法规的规定报请批准。
依指定依据办理
-/
def check_4fc121543f21_12 : Rule := ⟨.basis, "建设工程设计方案", "依照有关法律、法规的规定", "报请批准"⟩
theorem rule_4fc121543f21_12 (e : Evidence) :
    review check_4fc121543f21_12 e = .complete ↔ fulfilled check_4fc121543f21_12 e :=
  complete_iff check_4fc121543f21_12 e
example : tests check_4fc121543f21_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《荆门市苏家垄遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb305019e06d95e873d83
原文节选
第二十四条（节选）　对在苏家垄遗址保护工作中作出突出贡献的单位或者个人，荆门市、京山市人民政府及其有关主管部门应当按照国家有关规定给予褒扬激励。
依指定依据办理
-/
def check_4fc121543f21_24 : Rule := ⟨.basis, "对在苏家垄遗址保护工作中作出突出贡献的单位或者个人，荆门市、京山市人民政府及其有关主管部门", "按照国家有关规定", "给予褒扬激励"⟩
theorem rule_4fc121543f21_24 (e : Evidence) :
    review check_4fc121543f21_24 e = .complete ↔ fulfilled check_4fc121543f21_24 e :=
  complete_iff check_4fc121543f21_24 e
example : tests check_4fc121543f21_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《荆门市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047689963045d
原文节选
第九条（节选）　对在长湖流域保护和发展工作中作出突出贡献的单位和个人，长湖流域县级以上人民政府应当按照国家有关规定给予奖励。
依指定依据办理
-/
def check_855748727ad2_9 : Rule := ⟨.basis, "对在长湖流域保护和发展工作中作出突出贡献的单位和个人，长湖流域县级以上人民政府", "按照国家有关规定", "给予奖励"⟩
theorem rule_855748727ad2_9 (e : Evidence) :
    review check_855748727ad2_9 e = .complete ↔ fulfilled check_855748727ad2_9 e :=
  complete_iff check_855748727ad2_9 e
example : tests check_855748727ad2_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
