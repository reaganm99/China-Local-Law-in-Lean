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

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第四十二条（节选）　任何单位和个人不得将建筑垃圾混入生活垃圾，不得将危险废物混入建筑垃圾。
两项禁止
-/
def check_0ed34c737008_42 : Branch := ⟨.bb, "", "任何单位和个人", "将建筑垃圾混入生活垃圾", "将危险废物混入建筑垃圾"⟩
theorem rule_0ed34c737008_42 (e) :
    evaluate check_0ed34c737008_42 e = .opposed ↔ Violated check_0ed34c737008_42 e :=
  conflict_iff _ _
example : tests check_0ed34c737008_42 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第三十四条（节选）　确需占用农用地的，应当依法办理农用地转用审批手续。
分句条件义务
-/
def check_d03d68c0bed9_34 : Branch := ⟨.d, "确需占用农用地的", "", "依法办理农用地转用审批手续", ""⟩
theorem rule_d03d68c0bed9_34 (e) :
    evaluate check_d03d68c0bed9_34 e = .opposed ↔ Violated check_d03d68c0bed9_34 e :=
  conflict_iff _ _
example : tests check_d03d68c0bed9_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第四十四条（节选）　村民在取得新宅基地使用权前，应当签订退出原宅基地协议；
分句条件义务
-/
def check_d03d68c0bed9_44 : Branch := ⟨.d, "村民在取得新宅基地使用权前", "", "签订退出原宅基地协议", ""⟩
theorem rule_d03d68c0bed9_44 (e) :
    evaluate check_d03d68c0bed9_44 e = .opposed ↔ Violated check_d03d68c0bed9_44 e :=
  conflict_iff _ _
example : tests check_d03d68c0bed9_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第五十条（节选）　未经批准，不得进行建设。
分句条件禁止
-/
def check_d03d68c0bed9_50 : Branch := ⟨.b, "未经批准", "", "进行建设", ""⟩
theorem rule_d03d68c0bed9_50 (e) :
    evaluate check_d03d68c0bed9_50 e = .opposed ↔ Violated check_d03d68c0bed9_50 e :=
  conflict_iff _ _
example : tests check_d03d68c0bed9_50 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第三十五条（节选）　制作电影、电视、广告以及其他使用红色文化遗址和史料的，应当征得红色文化遗址保护责任人同意，并按照规定办理相关手续。
条件下的两项义务
-/
def check_7dbe70dc532a_35 : Branch := ⟨.dd, "制作电影、电视、广告以及其他使用红色文化遗址和史料的", "", "征得红色文化遗址保护责任人同意", "按照规定办理相关手续"⟩
theorem rule_7dbe70dc532a_35 (e) :
    evaluate check_7dbe70dc532a_35 e = .opposed ↔ Violated check_7dbe70dc532a_35 e :=
  conflict_iff _ _
example : tests check_7dbe70dc532a_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
