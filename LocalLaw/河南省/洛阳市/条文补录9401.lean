import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第十二条（节选）　编制有关开发利用规划，建设对生态环境有影响的项目，应当依法进行生态环境影响评价的，依照《中华人民共和国生态环境法典》等有关法律、法规的规定执行。
按明文援引核对办理
-/
def check_a3a759068a4b_12 : Rule :=
  ⟨"编制有关开发利用规划，建设对生态环境有影响的项目，应当依法进行生态环境影响评价的，", "依照", "《中华人民共和国生态环境法典》等有关法律、法规的规定", "执行", .direct⟩
theorem rule_a3a759068a4b_12 (e : Evidence) :
    review check_a3a759068a4b_12 e = success check_a3a759068a4b_12.mode ↔
    e.scope check_a3a759068a4b_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a3a759068a4b_12.authority = .yes ∧ e.version check_a3a759068a4b_12.authority = .yes ∧
    route check_a3a759068a4b_12 e = .yes ∧ e.performed check_a3a759068a4b_12.act = .yes ∧
    e.conformity check_a3a759068a4b_12.authority check_a3a759068a4b_12.act = .yes :=
  success_iff check_a3a759068a4b_12 e
example : tests check_a3a759068a4b_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《洛阳市夏玉米制种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b17f709ee
原文节选
第十条（节选）　申请、领取《种子生产许可证》，按照农业部《农作物种子生产经营许可证管理办法》规定执行。
按明文援引核对办理
-/
def check_0fd3b75f2297_10 : Rule :=
  ⟨"申请、领取《种子生产许可证》，", "按照", "农业部《农作物种子生产经营许可证管理办法》规定", "执行", .direct⟩
theorem rule_0fd3b75f2297_10 (e : Evidence) :
    review check_0fd3b75f2297_10 e = success check_0fd3b75f2297_10.mode ↔
    e.scope check_0fd3b75f2297_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0fd3b75f2297_10.authority = .yes ∧ e.version check_0fd3b75f2297_10.authority = .yes ∧
    route check_0fd3b75f2297_10 e = .yes ∧ e.performed check_0fd3b75f2297_10.act = .yes ∧
    e.conformity check_0fd3b75f2297_10.authority check_0fd3b75f2297_10.act = .yes :=
  success_iff check_0fd3b75f2297_10 e
example : tests check_0fd3b75f2297_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《洛阳市村级道路管理养护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1
原文节选
第十四条（节选）　村级道路养护的具体标准由市人民政府根据国家交通部、省交通厅有关规定制定。
按明文援引核对办理
-/
def check_51c67d151935_14 : Rule :=
  ⟨"村级道路养护的具体标准由市人民政府", "根据", "国家交通部、省交通厅有关规定", "制定", .direct⟩
theorem rule_51c67d151935_14 (e : Evidence) :
    review check_51c67d151935_14 e = success check_51c67d151935_14.mode ↔
    e.scope check_51c67d151935_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_51c67d151935_14.authority = .yes ∧ e.version check_51c67d151935_14.authority = .yes ∧
    route check_51c67d151935_14 e = .yes ∧ e.performed check_51c67d151935_14.act = .yes ∧
    e.conformity check_51c67d151935_14.authority check_51c67d151935_14.act = .yes :=
  success_iff check_51c67d151935_14 e
example : tests check_51c67d151935_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《洛阳市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3fc191322
原文节选
第十九条（节选）　对在法制宣传教育工作中弄虚作假骗取荣誉的，由批准机关予以撤销并依照有关规定处理。
按明文援引核对办理
-/
def check_745bc3093c10_19 : Rule :=
  ⟨"对在法制宣传教育工作中弄虚作假骗取荣誉的，由批准机关予以撤销并", "依照", "有关规定", "处理", .direct⟩
theorem rule_745bc3093c10_19 (e : Evidence) :
    review check_745bc3093c10_19 e = success check_745bc3093c10_19.mode ↔
    e.scope check_745bc3093c10_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_745bc3093c10_19.authority = .yes ∧ e.version check_745bc3093c10_19.authority = .yes ∧
    route check_745bc3093c10_19 e = .yes ∧ e.performed check_745bc3093c10_19.act = .yes ∧
    e.conformity check_745bc3093c10_19.authority check_745bc3093c10_19.act = .yes :=
  success_iff check_745bc3093c10_19 e
example : tests check_745bc3093c10_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《洛阳市洛阳三彩保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab2d89d5312a
原文节选
第十三条（节选）　无申请主体的，由所在县、区文化广电和旅游部门按照前款规定办理。
按明文援引核对办理
-/
def check_5bb76533898f_13 : Rule :=
  ⟨"无申请主体的，由所在县、区文化广电和旅游部门", "按照", "前款规定", "办理", .direct⟩
theorem rule_5bb76533898f_13 (e : Evidence) :
    review check_5bb76533898f_13 e = success check_5bb76533898f_13.mode ↔
    e.scope check_5bb76533898f_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5bb76533898f_13.authority = .yes ∧ e.version check_5bb76533898f_13.authority = .yes ∧
    route check_5bb76533898f_13 e = .yes ∧ e.performed check_5bb76533898f_13.act = .yes ∧
    e.conformity check_5bb76533898f_13.authority check_5bb76533898f_13.act = .yes :=
  success_iff check_5bb76533898f_13 e
example : tests check_5bb76533898f_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
