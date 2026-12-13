import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第二十五条（节选）　主持人可以询问陈述人；经主持人同意，其他听证人也可以向陈述人发问。
选项和选项分句分别核对
-/
def check_4c4d338f2d56_25 : Rule :=
  ⟨⟨"主持人", .option, "询问陈述人"⟩, ⟨"经主持人同意，其他听证人也", .option, "向陈述人发问"⟩⟩
theorem rule_4c4d338f2d56_25 (a b : Evidence) :
    verified check_4c4d338f2d56_25.first a (review check_4c4d338f2d56_25 a b).1 ∧
    verified check_4c4d338f2d56_25.second b (review check_4c4d338f2d56_25 a b).2 :=
  verified_pair check_4c4d338f2d56_25 a b
example : tests check_4c4d338f2d56_25 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第二十六条（节选）　陈述人可以就听证事项提交有关证据材料；必要时，主持人也可以要求陈述人提供有关证据材料。
选项和选项分句分别核对
-/
def check_4c4d338f2d56_26 : Rule :=
  ⟨⟨"陈述人", .option, "就听证事项提交有关证据材料"⟩, ⟨"必要时，主持人也", .option, "要求陈述人提供有关证据材料"⟩⟩
theorem rule_4c4d338f2d56_26 (a b : Evidence) :
    verified check_4c4d338f2d56_26.first a (review check_4c4d338f2d56_26 a b).1 ∧
    verified check_4c4d338f2d56_26.second b (review check_4c4d338f2d56_26 a b).2 :=
  verified_pair check_4c4d338f2d56_26 a b
example : tests check_4c4d338f2d56_26 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第三十条（节选）　经营者因建设和维护公用设施需进入某些土地和建筑物时，应当事先与权利人协商，有关权利人应当提供方便。
义务和义务分句分别核对
-/
def check_0549520b35d8_30 : Rule :=
  ⟨⟨"经营者因建设和维护公用设施需进入某些土地和建筑物时，", .duty, "事先与权利人协商"⟩, ⟨"有关权利人", .duty, "提供方便"⟩⟩
theorem rule_0549520b35d8_30 (a b : Evidence) :
    verified check_0549520b35d8_30.first a (review check_0549520b35d8_30 a b).1 ∧
    verified check_0549520b35d8_30.second b (review check_0549520b35d8_30 a b).2 :=
  verified_pair check_0549520b35d8_30 a b
example : tests check_0549520b35d8_30 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第四十三条（节选）　公用事业价格制定或者调整，可以由经营者或者公用事业公众监督组织、消费者组织、行业协会监管部门向价格主管部门提出书面申请；价格主管部门或者其他有关部门根据价格法有关规定也可以直接提出定价、调价方案。
选项和选项分句分别核对
-/
def check_0549520b35d8_43 : Rule :=
  ⟨⟨"公用事业价格制定或者调整，", .option, "由经营者或者公用事业公众监督组织、消费者组织、行业协会监管部门向价格主管部门提出书面申请"⟩, ⟨"价格主管部门或者其他有关部门根据价格法有关规定也", .option, "直接提出定价、调价方案"⟩⟩
theorem rule_0549520b35d8_43 (a b : Evidence) :
    verified check_0549520b35d8_43.first a (review check_0549520b35d8_43 a b).1 ∧
    verified check_0549520b35d8_43.second b (review check_0549520b35d8_43 a b).2 :=
  verified_pair check_0549520b35d8_43 a b
example : tests check_0549520b35d8_43 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第二十一条（节选）　常务委员会决定提请市人民代表大会审议的法规案，一般应当在会议举行的三十日前将法规草案发给代表，并可以适时组织代表研读讨论，征求代表的意见。
义务和选项分句分别核对
-/
def check_eed50226ea34_21 : Rule :=
  ⟨⟨"常务委员会决定提请市人民代表大会审议的法规案，一般", .duty, "在会议举行的三十日前将法规草案发给代表"⟩, ⟨"并", .option, "适时组织代表研读讨论，征求代表的意见"⟩⟩
theorem rule_eed50226ea34_21 (a b : Evidence) :
    verified check_eed50226ea34_21.first a (review check_eed50226ea34_21 a b).1 ∧
    verified check_eed50226ea34_21.second b (review check_eed50226ea34_21 a b).2 :=
  verified_pair check_eed50226ea34_21 a b
example : tests check_eed50226ea34_21 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第二十三条（节选）　住宅区居住楼层公共区域不得设置生活垃圾收集容器；除符合生活垃圾分类设施设备设置规范的收集容器外，住宅区公共区域（含地下公共空间）不得设置其他用于收集垃圾的容器。
禁令和禁令分句分别核对
-/
def check_c9757f2a337c_23 : Rule :=
  ⟨⟨"住宅区居住楼层公共区域", .ban, "设置生活垃圾收集容器"⟩, ⟨"除符合生活垃圾分类设施设备设置规范的收集容器外，住宅区公共区域（含地下公共空间）", .ban, "设置其他用于收集垃圾的容器"⟩⟩
theorem rule_c9757f2a337c_23 (a b : Evidence) :
    verified check_c9757f2a337c_23.first a (review check_c9757f2a337c_23 a b).1 ∧
    verified check_c9757f2a337c_23.second b (review check_c9757f2a337c_23 a b).2 :=
  verified_pair check_c9757f2a337c_23 a b
example : tests check_c9757f2a337c_23 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第二十条（节选）　因水资源紧缺无法满足正常供水时，市水务主管部门报经市人民政府批准，可以向单位用户发出限制用水指令；必要时，也可以向居民生活用户发出限制用水指令。
选项和选项分句分别核对
-/
def check_cbe905faf8ac_20 : Rule :=
  ⟨⟨"因水资源紧缺无法满足正常供水时，市水务主管部门报经市人民政府批准，", .option, "向单位用户发出限制用水指令"⟩, ⟨"必要时，也", .option, "向居民生活用户发出限制用水指令"⟩⟩
theorem rule_cbe905faf8ac_20 (a b : Evidence) :
    verified check_cbe905faf8ac_20.first a (review check_cbe905faf8ac_20 a b).1 ∧
    verified check_cbe905faf8ac_20.second b (review check_cbe905faf8ac_20 a b).2 :=
  verified_pair check_cbe905faf8ac_20 a b
example : tests check_cbe905faf8ac_20 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

end LocalLaw.Supplement
