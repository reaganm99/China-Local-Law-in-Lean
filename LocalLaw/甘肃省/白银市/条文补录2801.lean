import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第三十七条（节选）　常务委员会会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_e4ca6d605263_37 : Rule := ⟨"常务委员会会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_e4ca6d605263_37 (e : Evidence) :
    review check_e4ca6d605263_37 e = .met ↔ fulfilled check_e4ca6d605263_37 e :=
  met_iff check_e4ca6d605263_37 e
example : tests check_e4ca6d605263_37 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文节选
第十五条（节选）　相关行政管理部门和管线单位应当配合建设行政管理部门做好各自管线入廊工作。
配合职责核对
-/
def check_f63c41f8068a_15 : Rule := ⟨"相关行政管理部门和管线单位", .assistance, "配合", "建设行政管理部门做好各自管线入廊工作"⟩
theorem rule_f63c41f8068a_15 (e : Evidence) :
    review check_f63c41f8068a_15 e = .met ↔ fulfilled check_f63c41f8068a_15 e :=
  met_iff check_f63c41f8068a_15 e
example : tests check_f63c41f8068a_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文节选
第十二条（节选）　市、县（区）人民政府对本行政区域内重大、复杂违法案件应当组织城市管理综合执法部门和相关部门共同查处。
组织职责核对
-/
def check_8915c30b0427_12 : Rule := ⟨"市、县（区）人民政府对本行政区域内重大、复杂违法案件", .coordination, "组织", "城市管理综合执法部门和相关部门共同查处"⟩
theorem rule_8915c30b0427_12 (e : Evidence) :
    review check_8915c30b0427_12 e = .met ↔ fulfilled check_8915c30b0427_12 e :=
  met_iff check_8915c30b0427_12 e
example : tests check_8915c30b0427_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文节选
第十六条（节选）　市、县（区）城市绿地行政主管部门应当推进城市绿道建设，
推进职责核对
-/
def check_096385870b5a_16 : Rule := ⟨"市、县（区）城市绿地行政主管部门", .promotion, "推进", "城市绿道建设"⟩
theorem rule_096385870b5a_16 (e : Evidence) :
    review check_096385870b5a_16 e = .met ↔ fulfilled check_096385870b5a_16 e :=
  met_iff check_096385870b5a_16 e
example : tests check_096385870b5a_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第二十八条（节选）　市、县（区）人民政府住房城乡建设主管部门和其他有关行政主管部门应当推动再生水在线监测管理平台建设，
推动职责核对
-/
def check_fb37517ae2c8_28 : Rule := ⟨"市、县（区）人民政府住房城乡建设主管部门和其他有关行政主管部门", .promotion, "推动", "再生水在线监测管理平台建设"⟩
theorem rule_fb37517ae2c8_28 (e : Evidence) :
    review check_fb37517ae2c8_28 e = .met ↔ fulfilled check_fb37517ae2c8_28 e :=
  met_iff check_fb37517ae2c8_28 e
example : tests check_fb37517ae2c8_28 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第八条（节选）　报刊、广播、电视、互联网等公共媒体应当加强对永泰城址历史文化的宣传，
加强工作力度核对
-/
def check_375f46d7720c_8 : Rule := ⟨"报刊、广播、电视、互联网等公共媒体", .strengthen, "加强", "对永泰城址历史文化的宣传"⟩
theorem rule_375f46d7720c_8 (e : Evidence) :
    review check_375f46d7720c_8 e = .met ↔ fulfilled check_375f46d7720c_8 e :=
  met_iff check_375f46d7720c_8 e
example : tests check_375f46d7720c_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第二十二条（节选）　景泰县人民政府文物、住房和城乡建设、自然资源等部门，应当加强永泰城址保护区划内建筑高度、外墙、屋顶、庭院等空间风貌的管理。
加强工作力度核对
-/
def check_375f46d7720c_22 : Rule := ⟨"景泰县人民政府文物、住房和城乡建设、自然资源等部门，", .strengthen, "加强", "永泰城址保护区划内建筑高度、外墙、屋顶、庭院等空间风貌的管理"⟩
theorem rule_375f46d7720c_22 (e : Evidence) :
    review check_375f46d7720c_22 e = .met ↔ fulfilled check_375f46d7720c_22 e :=
  met_iff check_375f46d7720c_22 e
example : tests check_375f46d7720c_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第三十二条（节选）　祖厉河流域多个单位和个人共用入河排污口的责任主体，应当加强入河排污口监测，
加强工作力度核对
-/
def check_0dfddc58cb18_32 : Rule := ⟨"祖厉河流域多个单位和个人共用入河排污口的责任主体，", .strengthen, "加强", "入河排污口监测"⟩
theorem rule_0dfddc58cb18_32 (e : Evidence) :
    review check_0dfddc58cb18_32 e = .met ↔ fulfilled check_0dfddc58cb18_32 e :=
  met_iff check_0dfddc58cb18_32 e
example : tests check_0dfddc58cb18_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第二十三条（节选）　市、县（区）人民政府对列入保护目录且存续状态受到威胁、濒临消失的黄河文化资源，应当组织有关部门依法采取抢救性保护措施。
组织职责核对
-/
def check_4f6fbe856662_23 : Rule := ⟨"市、县（区）人民政府对列入保护目录且存续状态受到威胁、濒临消失的黄河文化资源，", .coordination, "组织", "有关部门依法采取抢救性保护措施"⟩
theorem rule_4f6fbe856662_23 (e : Evidence) :
    review check_4f6fbe856662_23 e = .met ↔ fulfilled check_4f6fbe856662_23 e :=
  met_iff check_4f6fbe856662_23 e
example : tests check_4f6fbe856662_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
