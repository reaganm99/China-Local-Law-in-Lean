import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文
第十三条　筹备组应当自成立之日起九十日内，组织召开首次业主大会会议，通过业主大会议事规则、管理规约，选举产生业主委员会。
期限余量 · 「自成立之日起九十日内」
-/
def left_ff8081819dba0be4019dce048a1937d9 := remaining .day 90
theorem rule_ff8081819dba0be4019dce048a1937d9 (used : Nat) :
    (∃ r : Int, left_ff8081819dba0be4019dce048a1937d9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff8081819dba0be4019dce048a1937d9 .day 89, left_ff8081819dba0be4019dce048a1937d9 .day 90, left_ff8081819dba0be4019dce048a1937d9 .day 91, left_ff8081819dba0be4019dce048a1937d9 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉兴市住房租赁管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc6b468b71ae
原文
第十三条　违反本规定第九条规定，导致发布的住房租赁信息不真实的，由住房城乡建设主管部门责令改正，可以处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_2c90e5ba6200715a0163fc6b468b71ae := inBand 20000 200000
theorem rule_2c90e5ba6200715a0163fc6b468b71ae (fen : Nat) :
    fine_2c90e5ba6200715a0163fc6b468b71ae fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_2c90e5ba6200715a0163fc6b468b71ae 19999, fine_2c90e5ba6200715a0163fc6b468b71ae 20000, fine_2c90e5ba6200715a0163fc6b468b71ae 200000, fine_2c90e5ba6200715a0163fc6b468b71ae 200001) =
    (false, true, true, false) := by decide

/- 《嘉兴市全民健身服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881e4f3ff04ff8
原文
第二十五条　违反本条例第十一条规定，全民健身设施管理人未履行相关管理职责的，按照下列规定分别予以处理：
（一）属于公共体育设施的，由体育主管部门责令限期改正；逾期不改正的，对负有责任的主管人员和其他直接责任人员依法给予处分；
（二）属于其他全民健身设施并向公众开放的，由体育主管部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff80818187c29b5001881e4f3ff04ff8 := inBand 100000 500000
theorem rule_ff80818187c29b5001881e4f3ff04ff8 (fen : Nat) :
    fine_ff80818187c29b5001881e4f3ff04ff8 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff80818187c29b5001881e4f3ff04ff8 99999, fine_ff80818187c29b5001881e4f3ff04ff8 100000, fine_ff80818187c29b5001881e4f3ff04ff8 500000, fine_ff80818187c29b5001881e4f3ff04ff8 500001) =
    (false, true, true, false) := by decide

/- 《嘉兴市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
原文
第十二条　养犬地点变更或者饲养的犬只死亡、失踪、转让的，养犬人应当自养犬地点变更或者犬只死亡、失踪、转让之日起十五日内办理变更或者注销手续。养犬人放弃饲养犬只的，应当将犬只送往犬只收容场所，并办理注销手续。
犬只狂犬病免疫有效期届满，养犬人未对犬只进行狂犬病免疫接种的，由养犬主管部门注销养犬准养登记。
期限余量 · 「自养犬地点变更或者犬只死亡、失踪、转让之日起十五日内」
-/
def left_ff8081817d096e43017d0ccf16be04fc := remaining .day 15
theorem rule_ff8081817d096e43017d0ccf16be04fc (used : Nat) :
    (∃ r : Int, left_ff8081817d096e43017d0ccf16be04fc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817d096e43017d0ccf16be04fc .day 14, left_ff8081817d096e43017d0ccf16be04fc .day 15, left_ff8081817d096e43017d0ccf16be04fc .day 16, left_ff8081817d096e43017d0ccf16be04fc .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文
第四十九条　市人民代表大会常务委员会应当在地方性法规公布之日起十五日内，将公布地方性法规的公告及地方性法规文本和有关材料报送省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
期限余量 · 「十五日内」
-/
def left_ff8081819014efb401905dfe16f35b58 := remaining .day 15
theorem rule_ff8081819014efb401905dfe16f35b58 (used : Nat) :
    (∃ r : Int, left_ff8081819014efb401905dfe16f35b58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819014efb401905dfe16f35b58 .day 14, left_ff8081819014efb401905dfe16f35b58 .day 15, left_ff8081819014efb401905dfe16f35b58 .day 16, left_ff8081819014efb401905dfe16f35b58 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉兴市南湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1
原文
第二十五条　违反本条例第三条第四款规定，擅自设置、移动、涂改或者损毁界标的，由南湖区综合行政执法机构责令改正，可以处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081819014efb401905e064ea35ba1 := inBand 100000 500000
theorem rule_ff8081819014efb401905e064ea35ba1 (fen : Nat) :
    fine_ff8081819014efb401905e064ea35ba1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819014efb401905e064ea35ba1 99999, fine_ff8081819014efb401905e064ea35ba1 100000, fine_ff8081819014efb401905e064ea35ba1 500000, fine_ff8081819014efb401905e064ea35ba1 500001) =
    (false, true, true, false) := by decide

/- 《嘉兴市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804efda436040a
原文
第十九条　违反本条例第十四条第二项、第三项和第四项规定之一，未按要求充装的，由应急管理部门责令改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081817fd9862501804efda436040a := inBand 1000000 3000000
theorem rule_ff8081817fd9862501804efda436040a (fen : Nat) :
    fine_ff8081817fd9862501804efda436040a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081817fd9862501804efda436040a 999999, fine_ff8081817fd9862501804efda436040a 1000000, fine_ff8081817fd9862501804efda436040a 3000000, fine_ff8081817fd9862501804efda436040a 3000001) =
    (false, true, true, false) := by decide

/- 《嘉兴市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018575b157775b16
原文
第十八条　违反本条例第十条第一款规定，擅自迁移或者砍伐的，由建设主管部门责令改正，可以处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff808181844232f7018575b157775b16 := inBand 200000 2000000
theorem rule_ff808181844232f7018575b157775b16 (fen : Nat) :
    fine_ff808181844232f7018575b157775b16 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff808181844232f7018575b157775b16 199999, fine_ff808181844232f7018575b157775b16 200000, fine_ff808181844232f7018575b157775b16 2000000, fine_ff808181844232f7018575b157775b16 2000001) =
    (false, true, true, false) := by decide

/- 《嘉兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0978b3017d0cc80b3904e6
原文
第十八条　违反本条例第十五条第三项规定，损毁防护、警示设施的，由文物主管部门责令改正，给予警告，可以并处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081817d0978b3017d0cc80b3904e6 := inBand 500000 5000000
theorem rule_ff8081817d0978b3017d0cc80b3904e6 (fen : Nat) :
    fine_ff8081817d0978b3017d0cc80b3904e6 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081817d0978b3017d0cc80b3904e6 499999, fine_ff8081817d0978b3017d0cc80b3904e6 500000, fine_ff8081817d0978b3017d0cc80b3904e6 5000000, fine_ff8081817d0978b3017d0cc80b3904e6 5000001) =
    (false, true, true, false) := by decide

/- 《嘉兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e910bc80b6855
原文
第二十三条　违反本条例第十条第七项规定，在禁止吸烟区域吸烟的，由卫生健康主管部门或者市、县（市、区）人民政府确定的部门责令改正，可以处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8080816e885374016e910bc80b6855 := inBand 5000 20000
theorem rule_ff8080816e885374016e910bc80b6855 (fen : Nat) :
    fine_ff8080816e885374016e910bc80b6855 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8080816e885374016e910bc80b6855 4999, fine_ff8080816e885374016e910bc80b6855 5000, fine_ff8080816e885374016e910bc80b6855 20000, fine_ff8080816e885374016e910bc80b6855 20001) =
    (false, true, true, false) := by decide

/- 《嘉兴市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d00b84d7c
原文
第十八条　违反本条例有关规定，露天焚烧秸秆的，由综合行政执法部门责令改正，可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_4028abcc612777930161280d00b84d7c := inBand 50000 200000
theorem rule_4028abcc612777930161280d00b84d7c (fen : Nat) :
    fine_4028abcc612777930161280d00b84d7c fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_4028abcc612777930161280d00b84d7c 49999, fine_4028abcc612777930161280d00b84d7c 50000, fine_4028abcc612777930161280d00b84d7c 200000, fine_4028abcc612777930161280d00b84d7c 200001) =
    (false, true, true, false) := by decide

/- 《嘉兴市西塘古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f29f7f74787
原文
第十九条　违反本条例第九条规定，对古镇传统风貌建筑构成破坏性影响的，由建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处一万元以上十万元以下的罚款，对个人并处五千元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081818a1cb709018a5f29f7f74787 := inBand 1000000 10000000
theorem rule_ff8081818a1cb709018a5f29f7f74787 (fen : Nat) :
    fine_ff8081818a1cb709018a5f29f7f74787 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081818a1cb709018a5f29f7f74787 999999, fine_ff8081818a1cb709018a5f29f7f74787 1000000, fine_ff8081818a1cb709018a5f29f7f74787 10000000, fine_ff8081818a1cb709018a5f29f7f74787 10000001) =
    (false, true, true, false) := by decide

/- 《嘉兴市餐饮业油烟管理办法》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c52472a40cdc
原文
第十四条　违反本办法第八条第一款规定,未经过油烟净化设施处理排放油烟的，由综合行政执法部门责令改正，处五千元以上五万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff80808171ba0ccc0171c52472a40cdc := inBand 500000 5000000
theorem rule_ff80808171ba0ccc0171c52472a40cdc (fen : Nat) :
    fine_ff80808171ba0ccc0171c52472a40cdc fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff80808171ba0ccc0171c52472a40cdc 499999, fine_ff80808171ba0ccc0171c52472a40cdc 500000, fine_ff80808171ba0ccc0171c52472a40cdc 5000000, fine_ff80808171ba0ccc0171c52472a40cdc 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
