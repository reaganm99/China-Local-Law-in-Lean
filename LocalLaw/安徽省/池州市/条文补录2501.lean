import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文节选
第七条（节选）　市、县人民政府制定国土空间规划应当充分考虑产业发展规划用地需求，
办理程度核对
-/
def check_61756dabb70e_7 : Rule := ⟨"市、县人民政府制定国土空间规划", .quality, "充分", "考虑产业发展规划用地需求"⟩
theorem rule_61756dabb70e_7 (e : Evidence) :
    review check_61756dabb70e_7 e = .met ↔ fulfilled check_61756dabb70e_7 e :=
  met_iff check_61756dabb70e_7 e
example : tests check_61756dabb70e_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《池州市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957
原文节选
第七条（节选）　农村供水应当优先实施城乡一体供水；
行动优先性核对
-/
def check_6ff258f3d1be_7 : Rule := ⟨"农村供水", .priority, "优先", "实施城乡一体供水"⟩
theorem rule_6ff258f3d1be_7 (e : Evidence) :
    review check_6ff258f3d1be_7 e = .met ↔ fulfilled check_6ff258f3d1be_7 e :=
  met_iff check_6ff258f3d1be_7 e
example : tests check_6ff258f3d1be_7 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文节选
第十二条（节选）　农村村民建设住房应当依法办理宅基地用地审批和建房规划许可。
行动合法性核对
-/
def check_ae117bee136b_12 : Rule := ⟨"农村村民建设住房", .lawful, "依法", "办理宅基地用地审批和建房规划许可"⟩
theorem rule_ae117bee136b_12 (e : Evidence) :
    review check_ae117bee136b_12 e = .met ↔ fulfilled check_ae117bee136b_12 e :=
  met_iff check_ae117bee136b_12 e
example : tests check_ae117bee136b_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第九条（节选）　报刊、广播、电视、网络等媒体应当积极开展古建筑文化的宣传教育，
办理程度核对
-/
def check_d8df5b731ae0_9 : Rule := ⟨"报刊、广播、电视、网络等媒体", .quality, "积极", "开展古建筑文化的宣传教育"⟩
theorem rule_d8df5b731ae0_9 (e : Evidence) :
    review check_d8df5b731ae0_9 e = .met ↔ fulfilled check_d8df5b731ae0_9 e :=
  met_iff check_d8df5b731ae0_9 e
example : tests check_d8df5b731ae0_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第八条（节选）　老年人子女以及其他负有赡养、扶养义务的人员，应当依法履行对居家老年人经济供养、生活照料、医疗护理、精神慰藉等义务，
行动合法性核对
-/
def check_a25ae08e6792_8 : Rule := ⟨"老年人子女以及其他负有赡养、扶养义务的人员，", .lawful, "依法", "履行对居家老年人经济供养、生活照料、医疗护理、精神慰藉等义务"⟩
theorem rule_a25ae08e6792_8 (e : Evidence) :
    review check_a25ae08e6792_8 e = .met ↔ fulfilled check_a25ae08e6792_8 e :=
  met_iff check_a25ae08e6792_8 e
example : tests check_a25ae08e6792_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第十二条（节选）　新建居住区应当按照每百户使用面积不少于三十平方米、单体建筑使用面积不少于三百五十平方米的标准配置居家养老服务用房。
行动与明示依据核对
-/
def check_a25ae08e6792_12 : Rule := ⟨"新建居住区", .reference, "按照每百户使用面积不少于三十平方米、单体建筑使用面积不少于三百五十平方米的标准", "配置居家养老服务用房"⟩
theorem rule_a25ae08e6792_12 (e : Evidence) :
    review check_a25ae08e6792_12 e = .met ↔ fulfilled check_a25ae08e6792_12 e :=
  met_iff check_a25ae08e6792_12 e
example : tests check_a25ae08e6792_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文节选
第七条（节选）　国家机关、企事业单位、群团组织以及其他组织，应当积极参与文明行为促进工作。
办理程度核对
-/
def check_13d2d2e04aa2_7 : Rule := ⟨"国家机关、企事业单位、群团组织以及其他组织，", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_13d2d2e04aa2_7 (e : Evidence) :
    review check_13d2d2e04aa2_7 e = .met ↔ fulfilled check_13d2d2e04aa2_7 e :=
  met_iff check_13d2d2e04aa2_7 e
example : tests check_13d2d2e04aa2_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文节选
第二十一条（节选）　报刊、广播、电视、网络等媒体，应当积极宣传文明行为规范，
办理程度核对
-/
def check_13d2d2e04aa2_21 : Rule := ⟨"报刊、广播、电视、网络等媒体，", .quality, "积极", "宣传文明行为规范"⟩
theorem rule_13d2d2e04aa2_21 (e : Evidence) :
    review check_13d2d2e04aa2_21 e = .met ↔ fulfilled check_13d2d2e04aa2_21 e :=
  met_iff check_13d2d2e04aa2_21 e
example : tests check_13d2d2e04aa2_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《池州市旅游垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a4864d837f4
原文节选
第十三条（节选）　已经分类投放的旅游垃圾，应当按照规定进行分类收集、分类运输、分类处理。
行动与明示依据核对
-/
def check_258bd5866c6b_13 : Rule := ⟨"已经分类投放的旅游垃圾，", .reference, "按照规定", "进行分类收集、分类运输、分类处理"⟩
theorem rule_258bd5866c6b_13 (e : Evidence) :
    review check_258bd5866c6b_13 e = .met ↔ fulfilled check_258bd5866c6b_13 e :=
  met_iff check_258bd5866c6b_13 e
example : tests check_258bd5866c6b_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《池州市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844fbfb59a3710
原文节选
第六条（节选）　城市园林绿化、公共资源交易、交通运输、铁路、民航、海关、电力、通信、邮政等相关部门和单位应当按照各自职责做好松材线虫病防治的相关工作。
行动与明示依据核对
-/
def check_18ad8f5e61a1_6 : Rule := ⟨"城市园林绿化、公共资源交易、交通运输、铁路、民航、海关、电力、通信、邮政等相关部门和单位", .reference, "按照各自职责", "做好松材线虫病防治的相关工作"⟩
theorem rule_18ad8f5e61a1_6 (e : Evidence) :
    review check_18ad8f5e61a1_6 e = .met ↔ fulfilled check_18ad8f5e61a1_6 e :=
  met_iff check_18ad8f5e61a1_6 e
example : tests check_18ad8f5e61a1_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第十条（节选）　河道采砂规划应当充分考虑河道生态环境保护和防洪、通航、涉河工程安全要求，
办理程度核对
-/
def check_5d04df693b27_10 : Rule := ⟨"河道采砂规划", .quality, "充分", "考虑河道生态环境保护和防洪、通航、涉河工程安全要求"⟩
theorem rule_5d04df693b27_10 (e : Evidence) :
    review check_5d04df693b27_10 e = .met ↔ fulfilled check_5d04df693b27_10 e :=
  met_iff check_5d04df693b27_10 e
example : tests check_5d04df693b27_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
