import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文
第十三条　县级人民政府应当每五年对本行政区域内的历史文化资源开展普查或者进行征集；对单位和个人提供的历史文化资源保护线索应当立即组织核实，具有保护价值的，确定为预先保护对象。
预先保护对象所在地乡镇人民政府、街道办事处应当自预先保护对象确定之日起十日内书面告知所有权人、使用人或者代管人，明确保护责任。
期限余量 · 「自预先保护对象确定之日起十日内」
-/
def left_ff8081819ff54a6401a069eaea620197 := remaining .day 10
theorem rule_ff8081819ff54a6401a069eaea620197 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a069eaea620197 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819ff54a6401a069eaea620197 .day 9, left_ff8081819ff54a6401a069eaea620197 .day 10, left_ff8081819ff54a6401a069eaea620197 .day 11, left_ff8081819ff54a6401a069eaea620197 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文
第四十六条　违反本条例第二十三条第三款规定的，由综合行政执法部门处以200元以上1000元以下的罚款，并收容犬只。
罚款区间 · 「200元以上1000元以下的罚款」
-/
def fine_ff8081817e9b1ec8017eee714d1a37de := inBand 20000 100000
theorem rule_ff8081817e9b1ec8017eee714d1a37de (fen : Nat) :
    fine_ff8081817e9b1ec8017eee714d1a37de fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081817e9b1ec8017eee714d1a37de 19999, fine_ff8081817e9b1ec8017eee714d1a37de 20000, fine_ff8081817e9b1ec8017eee714d1a37de 100000, fine_ff8081817e9b1ec8017eee714d1a37de 100001) =
    (false, true, true, false) := by decide

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文
第三十六条　违反本条例第十七条规定，建设单位未按照审核通过的设计方案施工，致使绿地率未达到标准的，由综合行政执法部门责令限期改正；逾期不改正的，按照不达标面积处以每平方米2000元以上5000元以下罚款。
罚款区间 · 「2000元以上5000元以下罚款」
-/
def fine_ff80818186266c7a01862ee6cb092b52 := inBand 200000 500000
theorem rule_ff80818186266c7a01862ee6cb092b52 (fen : Nat) :
    fine_ff80818186266c7a01862ee6cb092b52 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff80818186266c7a01862ee6cb092b52 199999, fine_ff80818186266c7a01862ee6cb092b52 200000, fine_ff80818186266c7a01862ee6cb092b52 500000, fine_ff80818186266c7a01862ee6cb092b52 500001) =
    (false, true, true, false) := by decide

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文
第十二条　新建、扩建、改建燃气工程验收合格后，建设单位应当及时向建设行政主管部门或者其他有关部门移交建设项目档案，并自竣工验收合格之日起15日内，将竣工验收情况报燃气管理部门备案。
期限余量 · 「自竣工验收合格之日起15日内」
-/
def left_ff808181927f12760192c2a9b8046deb := remaining .day 15
theorem rule_ff808181927f12760192c2a9b8046deb (used : Nat) :
    (∃ r : Int, left_ff808181927f12760192c2a9b8046deb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f12760192c2a9b8046deb .day 14, left_ff808181927f12760192c2a9b8046deb .day 15, left_ff808181927f12760192c2a9b8046deb .day 16, left_ff808181927f12760192c2a9b8046deb .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文
第三十三条　违反本条例第二十三条第九项行为的，由生态环境主管部门责令停止违法行为，限期整改，消除污染，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819ff54a6401a069e93d6c016d := inBand 1000000 10000000
theorem rule_ff8081819ff54a6401a069e93d6c016d (fen : Nat) :
    fine_ff8081819ff54a6401a069e93d6c016d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a069e93d6c016d 999999, fine_ff8081819ff54a6401a069e93d6c016d 1000000, fine_ff8081819ff54a6401a069e93d6c016d 10000000, fine_ff8081819ff54a6401a069e93d6c016d 10000001) =
    (false, true, true, false) := by decide

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文
第五十七条　违反本条例第三十九条规定，规划区建设用地内集中新建建设项目的建设单位、施工单位将雨水管网、污水管网相互混接的，由城镇排水主管部门责令改正，并处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8081819ff54a6401a069e8acb30167 := inBand 5000000 10000000
theorem rule_ff8081819ff54a6401a069e8acb30167 (fen : Nat) :
    fine_ff8081819ff54a6401a069e8acb30167 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a069e8acb30167 4999999, fine_ff8081819ff54a6401a069e8acb30167 5000000, fine_ff8081819ff54a6401a069e8acb30167 10000000, fine_ff8081819ff54a6401a069e8acb30167 10000001) =
    (false, true, true, false) := by decide

/- 《遵义市红高粱生产环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818b8f7f62018ba3981b143c65
原文
第十九条　违反本规定第十七条第一项规定的，由农业农村主管部门责令停止侵占、毁坏行为，限期恢复原状，可处以1000元以上1万元以下罚款。
违反本规定第十七条第五项规定的，由农业农村主管部门责令改正，给予警告或者通报批评；造成严重后果的，对农业生产经营组织可处以1万元以上3万元以下罚款，对个人可处以1000元以上3000元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def fine_ff8081818b8f7f62018ba3981b143c65 := inBand 100000 1000000
theorem rule_ff8081818b8f7f62018ba3981b143c65 (fen : Nat) :
    fine_ff8081818b8f7f62018ba3981b143c65 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081818b8f7f62018ba3981b143c65 99999, fine_ff8081818b8f7f62018ba3981b143c65 100000, fine_ff8081818b8f7f62018ba3981b143c65 1000000, fine_ff8081818b8f7f62018ba3981b143c65 1000001) =
    (false, true, true, false) := by decide

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文
第三十六条　违反本条例第十九条规定，监理单位为未取得规划许可的建（构）筑物建设工程提供监理服务的，由住房城乡建设主管部门没收违法所得，可并处以2万元以上10万元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def fine_ff8081818d0c9751018d112bcf150e65 := inBand 2000000 10000000
theorem rule_ff8081818d0c9751018d112bcf150e65 (fen : Nat) :
    fine_ff8081818d0c9751018d112bcf150e65 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081818d0c9751018d112bcf150e65 1999999, fine_ff8081818d0c9751018d112bcf150e65 2000000, fine_ff8081818d0c9751018d112bcf150e65 10000000, fine_ff8081818d0c9751018d112bcf150e65 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
