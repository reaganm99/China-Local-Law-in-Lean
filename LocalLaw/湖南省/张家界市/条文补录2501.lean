import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第四十一条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作；
行动时效性核对
-/
def check_97552dd6ac9a_41 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_97552dd6ac9a_41 (e : Evidence) :
    review check_97552dd6ac9a_41 e = .met ↔ fulfilled check_97552dd6ac9a_41 e :=
  met_iff check_97552dd6ac9a_41 e
example : tests check_97552dd6ac9a_41 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第十一条（节选）　组织编制和修改城乡规划、土地利用总体规划、交通规划等，应当优先满足全域旅游发展需要，
行动优先性核对
-/
def check_3511dabcf897_11 : Rule := ⟨"组织编制和修改城乡规划、土地利用总体规划、交通规划等，", .priority, "优先", "满足全域旅游发展需要"⟩
theorem rule_3511dabcf897_11 (e : Evidence) :
    review check_3511dabcf897_11 e = .met ↔ fulfilled check_3511dabcf897_11 e :=
  met_iff check_3511dabcf897_11 e
example : tests check_3511dabcf897_11 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第二十五条（节选）　景区建设应当依法进行环境影响评价，
行动合法性核对
-/
def check_3511dabcf897_25 : Rule := ⟨"景区建设", .lawful, "依法", "进行环境影响评价"⟩
theorem rule_3511dabcf897_25 (e : Evidence) :
    review check_3511dabcf897_25 e = .met ↔ fulfilled check_3511dabcf897_25 e :=
  met_iff check_3511dabcf897_25 e
example : tests check_3511dabcf897_25 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第四十一条（节选）　旅游主管部门应当充分运用现代网络信息平台开展旅游促销，
办理程度核对
-/
def check_3511dabcf897_41 : Rule := ⟨"旅游主管部门", .quality, "充分", "运用现代网络信息平台开展旅游促销"⟩
theorem rule_3511dabcf897_41 (e : Evidence) :
    review check_3511dabcf897_41 e = .met ↔ fulfilled check_3511dabcf897_41 e :=
  met_iff check_3511dabcf897_41 e
example : tests check_3511dabcf897_41 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张家界市景区无障碍环境建设规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a6d5c33a117da
原文节选
第五条（节选）　广播、电视、报刊以及网络媒体等新闻媒介应当按照规定开展景区无障碍环境公益宣传。
行动与明示依据核对
-/
def check_50eba88030dc_5 : Rule := ⟨"广播、电视、报刊以及网络媒体等新闻媒介", .reference, "按照规定", "开展景区无障碍环境公益宣传"⟩
theorem rule_50eba88030dc_5 (e : Evidence) :
    review check_50eba88030dc_5 e = .met ↔ fulfilled check_50eba88030dc_5 e :=
  met_iff check_50eba88030dc_5 e
example : tests check_50eba88030dc_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文节选
第九条（节选）　各成员单位应当按照各自的职责做好爱国卫生工作。
行动与明示依据核对
-/
def check_ee65727510aa_9 : Rule := ⟨"各成员单位", .reference, "按照各自的职责", "做好爱国卫生工作"⟩
theorem rule_ee65727510aa_9 (e : Evidence) :
    review check_ee65727510aa_9 e = .met ↔ fulfilled check_ee65727510aa_9 e :=
  met_iff check_ee65727510aa_9 e
example : tests check_ee65727510aa_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
