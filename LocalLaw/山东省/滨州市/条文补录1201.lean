import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《滨州市保护传承吕剧文化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e
原文节选
第九条（节选）　市、有关县（市、区）人民政府文化和旅游主管部门应当会同有关部门开展吕剧资源调查，
会同办理
-/
def check_a942eebba908_9 : Rule := ⟨.joint, "市、有关县（市、区）人民政府文化和旅游主管部门", "会同有关部门", "开展吕剧资源调查"⟩
theorem rule_a942eebba908_9 (e : Evidence) :
    review check_a942eebba908_9 e = .complete ↔ fulfilled check_a942eebba908_9 e :=
  complete_iff check_a942eebba908_9 e
example : tests check_a942eebba908_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第二十九条（节选）　各代表团对地方性法规案的审议意见，应当书面报送大会秘书处。
书面方式
-/
def check_de3dc0281809_29 : Rule := ⟨.written, "各代表团对地方性法规案的审议意见，", "书面", "报送大会秘书处"⟩
theorem rule_de3dc0281809_29 (e : Evidence) :
    review check_de3dc0281809_29 e = .complete ↔ fulfilled check_de3dc0281809_29 e :=
  complete_iff check_de3dc0281809_29 e
example : tests check_de3dc0281809_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第七十二条（节选）　地方性法规实施后，上位法就同一事项作出新规定或者修改、废止的，负责法规实施的部门、单位应当及时书面报告市人民代表大会常务委员会。
及时办理
-/
def check_de3dc0281809_72 : Rule := ⟨.time, "地方性法规实施后，上位法就同一事项作出新规定或者修改、废止的，负责法规实施的部门、单位", "及时", "书面报告市人民代表大会常务委员会"⟩
theorem rule_de3dc0281809_72 (e : Evidence) :
    review check_de3dc0281809_72 e = .complete ↔ fulfilled check_de3dc0281809_72 e :=
  complete_iff check_de3dc0281809_72 e
example : tests check_de3dc0281809_72 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第三十三条（节选）　对涉及违法建设的设计、施工、监理等单位及其直接责任人员，城乡规划主管部门应当及时通报行业主管部门处理。
及时办理
-/
def check_0c9ba6bfcf7f_33 : Rule := ⟨.time, "对涉及违法建设的设计、施工、监理等单位及其直接责任人员，城乡规划主管部门", "及时", "通报行业主管部门处理"⟩
theorem rule_0c9ba6bfcf7f_33 (e : Evidence) :
    review check_0c9ba6bfcf7f_33 e = .complete ↔ fulfilled check_0c9ba6bfcf7f_33 e :=
  complete_iff check_0c9ba6bfcf7f_33 e
example : tests check_0c9ba6bfcf7f_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第二十三条（节选）　市、县（市）人民政府自然资源规划部门应当会同住房城乡建设、城市管理等部门对建设项目落实城市景观风貌控制和引导要求情况进行监督检查。
会同办理
-/
def check_6b1adc7dcc75_23 : Rule := ⟨.joint, "市、县（市）人民政府自然资源规划部门", "会同住房城乡建设、城市管理等部门", "对建设项目落实城市景观风貌控制和引导要求情况进行监督检查"⟩
theorem rule_6b1adc7dcc75_23 (e : Evidence) :
    review check_6b1adc7dcc75_23 e = .complete ↔ fulfilled check_6b1adc7dcc75_23 e :=
  complete_iff check_6b1adc7dcc75_23 e
example : tests check_6b1adc7dcc75_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文节选
第七条（节选）　城市绿化行政主管部门应当向社会公布投诉、举报方式，
社会公开
-/
def check_2047fc9d98bc_7 : Rule := ⟨.publicNotice, "城市绿化行政主管部门", "向社会", "公布投诉、举报方式"⟩
theorem rule_2047fc9d98bc_7 (e : Evidence) :
    review check_2047fc9d98bc_7 e = .complete ↔ fulfilled check_2047fc9d98bc_7 e :=
  complete_iff check_2047fc9d98bc_7 e
example : tests check_2047fc9d98bc_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文节选
第九条（节选）　市、县（市）自然资源规划行政主管部门应当会同本级城市绿化行政主管部门根据国土空间总体规划、城市绿地系统规划和详细规划划定城市绿线，
会同办理
-/
def check_2047fc9d98bc_9 : Rule := ⟨.joint, "市、县（市）自然资源规划行政主管部门", "会同本级城市绿化行政主管部门", "根据国土空间总体规划、城市绿地系统规划和详细规划划定城市绿线"⟩
theorem rule_2047fc9d98bc_9 (e : Evidence) :
    review check_2047fc9d98bc_9 e = .complete ↔ fulfilled check_2047fc9d98bc_9 e :=
  complete_iff check_2047fc9d98bc_9 e
example : tests check_2047fc9d98bc_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第九条（节选）　市、县（市、区）、镇人民政府应当定期对城镇容貌和环境卫生管理工作进行检查，
周期办理
-/
def check_2db1b8a357d7_9 : Rule := ⟨.period, "市、县（市、区）、镇人民政府", "定期", "对城镇容貌和环境卫生管理工作进行检查"⟩
theorem rule_2db1b8a357d7_9 (e : Evidence) :
    review check_2db1b8a357d7_9 e = .complete ↔ fulfilled check_2db1b8a357d7_9 e :=
  complete_iff check_2db1b8a357d7_9 e
example : tests check_2db1b8a357d7_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第四十条（节选）　垃圾收集区、不流动水体积存区等区域应当定期进行蚊蝇消杀。
周期办理
-/
def check_2db1b8a357d7_40 : Rule := ⟨.period, "垃圾收集区、不流动水体积存区等区域", "定期", "进行蚊蝇消杀"⟩
theorem rule_2db1b8a357d7_40 (e : Evidence) :
    review check_2db1b8a357d7_40 e = .complete ↔ fulfilled check_2db1b8a357d7_40 e :=
  complete_iff check_2db1b8a357d7_40 e
example : tests check_2db1b8a357d7_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滨州市工程建设项目并联审批管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d5ff94239d6
原文节选
第十三条（节选）　相关部门应当按时参加联合会审，
按时办理
-/
def check_69cd73b828e4_13 : Rule := ⟨.time, "相关部门", "按时", "参加联合会审"⟩
theorem rule_69cd73b828e4_13 (e : Evidence) :
    review check_69cd73b828e4_13 e = .complete ↔ fulfilled check_69cd73b828e4_13 e :=
  complete_iff check_69cd73b828e4_13 e
example : tests check_69cd73b828e4_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滨州市工程建设项目并联审批管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d5ff94239d6
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当根据本规定制定实施细则，
依指定依据办理
-/
def check_69cd73b828e4_22 : Rule := ⟨.basis, "市、县（市、区）人民政府", "根据本规定", "制定实施细则"⟩
theorem rule_69cd73b828e4_22 (e : Evidence) :
    review check_69cd73b828e4_22 e = .complete ↔ fulfilled check_69cd73b828e4_22 e :=
  complete_iff check_69cd73b828e4_22 e
example : tests check_69cd73b828e4_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第二十一条（节选）　因见义勇为受到人身伤害，情况特殊确有实际困难需要救助的，市、县（区）人民政府应当按照有关规定给予救助。
依指定依据办理
-/
def check_381d90849260_21 : Rule := ⟨.basis, "因见义勇为受到人身伤害，情况特殊确有实际困难需要救助的，市、县（区）人民政府", "按照有关规定", "给予救助"⟩
theorem rule_381d90849260_21 (e : Evidence) :
    review check_381d90849260_21 e = .complete ↔ fulfilled check_381d90849260_21 e :=
  complete_iff check_381d90849260_21 e
example : tests check_381d90849260_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第四十一条（节选）　有关部门应当及时报送本部门采集的文明行为和不文明行为信息。
及时办理
-/
def check_381d90849260_41 : Rule := ⟨.time, "有关部门", "及时", "报送本部门采集的文明行为和不文明行为信息"⟩
theorem rule_381d90849260_41 (e : Evidence) :
    review check_381d90849260_41 e = .complete ↔ fulfilled check_381d90849260_41 e :=
  complete_iff check_381d90849260_41 e
example : tests check_381d90849260_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《滨州市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b61877ee104e2
原文节选
第十条（节选）　市、县（市、区）负责网格化服务管理工作的机构应当会同有关部门编制网格服务管理事项清单，
会同办理
-/
def check_bdce0a67b747_10 : Rule := ⟨.joint, "市、县（市、区）负责网格化服务管理工作的机构", "会同有关部门", "编制网格服务管理事项清单"⟩
theorem rule_bdce0a67b747_10 (e : Evidence) :
    review check_bdce0a67b747_10 e = .complete ↔ fulfilled check_bdce0a67b747_10 e :=
  complete_iff check_bdce0a67b747_10 e
example : tests check_bdce0a67b747_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
