import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第二条（节选）　市政府规章的备案审查等活动，依照本条例的有关规定执行。
按明文援引核对办理
-/
def check_5d22049e413e_2 : Rule :=
  ⟨"市政府规章的备案审查等活动，", "依照", "本条例的有关规定", "执行", .direct⟩
theorem rule_5d22049e413e_2 (e : Evidence) :
    review check_5d22049e413e_2 e = success check_5d22049e413e_2.mode ↔
    e.scope check_5d22049e413e_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5d22049e413e_2.authority = .yes ∧ e.version check_5d22049e413e_2.authority = .yes ∧
    route check_5d22049e413e_2 e = .yes ∧ e.performed check_5d22049e413e_2.act = .yes ∧
    e.conformity check_5d22049e413e_2.authority check_5d22049e413e_2.act = .yes :=
  success_iff check_5d22049e413e_2 e
example : tests check_5d22049e413e_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第三条（节选）　严格执行请示报告制度，立法工作中的重大事项，按照党领导立法工作的有关规定及时请示报告。
按明文援引核对办理
-/
def check_5d22049e413e_3 : Rule :=
  ⟨"严格执行请示报告制度，立法工作中的重大事项，", "按照", "党领导立法工作的有关规定", "及时请示报告", .direct⟩
theorem rule_5d22049e413e_3 (e : Evidence) :
    review check_5d22049e413e_3 e = success check_5d22049e413e_3.mode ↔
    e.scope check_5d22049e413e_3.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5d22049e413e_3.authority = .yes ∧ e.version check_5d22049e413e_3.authority = .yes ∧
    route check_5d22049e413e_3 e = .yes ∧ e.performed check_5d22049e413e_3.act = .yes ∧
    e.conformity check_5d22049e413e_3.authority check_5d22049e413e_3.act = .yes :=
  success_iff check_5d22049e413e_3 e
example : tests check_5d22049e413e_3 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第二十六条（节选）　住宅室温检测方式和退费标准，按照省有关规定执行。
按明文援引核对办理
-/
def check_f36863c622a0_26 : Rule :=
  ⟨"住宅室温检测方式和退费标准，", "按照", "省有关规定", "执行", .direct⟩
theorem rule_f36863c622a0_26 (e : Evidence) :
    review check_f36863c622a0_26 e = success check_f36863c622a0_26.mode ↔
    e.scope check_f36863c622a0_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f36863c622a0_26.authority = .yes ∧ e.version check_f36863c622a0_26.authority = .yes ∧
    route check_f36863c622a0_26 e = .yes ∧ e.performed check_f36863c622a0_26.act = .yes ∧
    e.conformity check_f36863c622a0_26.authority check_f36863c622a0_26.act = .yes :=
  success_iff check_f36863c622a0_26 e
example : tests check_f36863c622a0_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第二十二条（节选）　机动车停车行为按照《葫芦岛市机动车停车管理条例》和相关法律、法规规定执行。
按明文援引核对办理
-/
def check_91534527b6ac_22 : Rule :=
  ⟨"机动车停车行为", "按照", "《葫芦岛市机动车停车管理条例》和相关法律、法规规定", "执行", .direct⟩
theorem rule_91534527b6ac_22 (e : Evidence) :
    review check_91534527b6ac_22 e = success check_91534527b6ac_22.mode ↔
    e.scope check_91534527b6ac_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_91534527b6ac_22.authority = .yes ∧ e.version check_91534527b6ac_22.authority = .yes ∧
    route check_91534527b6ac_22 e = .yes ∧ e.performed check_91534527b6ac_22.act = .yes ∧
    e.conformity check_91534527b6ac_22.authority check_91534527b6ac_22.act = .yes :=
  success_iff check_91534527b6ac_22 e
example : tests check_91534527b6ac_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《葫芦岛市渔港和海洋渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370
原文节选
第九条（节选）　渔港建设使用土地和海域，应当按照城乡规划、土地、海域使用、河道和航道管理等法律、法规的规定办理。
按明文援引核对办理
-/
def check_2a5e490a7b2b_9 : Rule :=
  ⟨"渔港建设使用土地和海域，应当", "按照", "城乡规划、土地、海域使用、河道和航道管理等法律、法规的规定", "办理", .direct⟩
theorem rule_2a5e490a7b2b_9 (e : Evidence) :
    review check_2a5e490a7b2b_9 e = success check_2a5e490a7b2b_9.mode ↔
    e.scope check_2a5e490a7b2b_9.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2a5e490a7b2b_9.authority = .yes ∧ e.version check_2a5e490a7b2b_9.authority = .yes ∧
    route check_2a5e490a7b2b_9 e = .yes ∧ e.performed check_2a5e490a7b2b_9.act = .yes ∧
    e.conformity check_2a5e490a7b2b_9.authority check_2a5e490a7b2b_9.act = .yes :=
  success_iff check_2a5e490a7b2b_9 e
example : tests check_2a5e490a7b2b_9 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
