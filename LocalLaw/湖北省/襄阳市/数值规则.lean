import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文
第三十四条　违反本条例第二十七条规定，有下列行为之一的，由襄阳古城管理委员会责令限期改正；逾期未改正的，依法责令拆除，并处二百元以上五百元以下的罚款：
（一）未按照规定标准在街巷道路两侧安装和设置广告、店铺招牌、灯箱、橱窗、电子显示屏、遮光（雨）棚等设施设备，影响古城风貌的；
（二）在街巷道路两侧安装空调外机、无线电发射设备等设施，未进行隐蔽安装或者未做必要装饰，破坏古城景观的。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def fine_ff8081819ff541ea01a08a39a0df5ad3 := inBand 20000 50000
theorem rule_ff8081819ff541ea01a08a39a0df5ad3 (fen : Nat) :
    fine_ff8081819ff541ea01a08a39a0df5ad3 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8081819ff541ea01a08a39a0df5ad3 19999, fine_ff8081819ff541ea01a08a39a0df5ad3 20000, fine_ff8081819ff541ea01a08a39a0df5ad3 50000, fine_ff8081819ff541ea01a08a39a0df5ad3 50001) =
    (false, true, true, false) := by decide

/- 《襄阳古城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd2c5a3e33
原文
第二十条　违反本条例第十五条第二款规定，擅自利用城墙开展影视拍摄、展览展示等活动的，由城墙管理机构责令停止违法行为，没收违法所得，并处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_4028abcc61277793016127fd2c5a3e33 := inBand 1000000 5000000
theorem rule_4028abcc61277793016127fd2c5a3e33 (fen : Nat) :
    fine_4028abcc61277793016127fd2c5a3e33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127fd2c5a3e33 999999, fine_4028abcc61277793016127fd2c5a3e33 1000000, fine_4028abcc61277793016127fd2c5a3e33 5000000, fine_4028abcc61277793016127fd2c5a3e33 5000001) =
    (false, true, true, false) := by decide

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文
第四十二条　常务委员会通过的地方性法规，应当自通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布。
期限余量 · 「自通过之日起十五日内」
-/
def left_4028abcc612777930161280a858a4bcd := remaining .day 15
theorem rule_4028abcc612777930161280a858a4bcd (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280a858a4bcd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161280a858a4bcd .day 14, left_4028abcc612777930161280a858a4bcd .day 15, left_4028abcc612777930161280a858a4bcd .day 16, left_4028abcc612777930161280a858a4bcd .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《襄阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe
原文
第二十四条　违反本条例第十七条第二项、第三项规定，对已经分类的生活垃圾混装运输或者未密闭运输生活垃圾的，由环境卫生主管部门责令改正，并处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff8081819ff54ab801a08a38c7564dbe := inBand 200000 1000000
theorem rule_ff8081819ff54ab801a08a38c7564dbe (fen : Nat) :
    fine_ff8081819ff54ab801a08a38c7564dbe fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819ff54ab801a08a38c7564dbe 199999, fine_ff8081819ff54ab801a08a38c7564dbe 200000, fine_ff8081819ff54ab801a08a38c7564dbe 1000000, fine_ff8081819ff54ab801a08a38c7564dbe 1000001) =
    (false, true, true, false) := by decide

/- 《襄阳市古山寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf73440cf2d51
原文
第二十二条　违反本条例第十六条、第十八条规定，对未核定公布为不可移动文物的古山寨修缮、抢险加固、开发利用不符合规定要求的，由古山寨所在地县（市、区）人民政府文化和旅游主管部门责令改正，限期恢复原状，逾期未恢复的，可以处一千元以上一万元以下罚款；造成严重后果的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081818c24df58018cf73440cf2d51 := inBand 1000000 10000000
theorem rule_ff8081818c24df58018cf73440cf2d51 (fen : Nat) :
    fine_ff8081818c24df58018cf73440cf2d51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081818c24df58018cf73440cf2d51 999999, fine_ff8081818c24df58018cf73440cf2d51 1000000, fine_ff8081818c24df58018cf73440cf2d51 10000000, fine_ff8081818c24df58018cf73440cf2d51 10000001) =
    (false, true, true, false) := by decide

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文
第三十六条　违反本条例第二十八条规定，有下列情形之一的，由城市管理部门，责令停止违法行为，处一万元以上十万元以下的罚款：
（一）个人以及未纳入运输企业管理名录的单位从事建筑垃圾运输的；
（二）施工单位将建筑垃圾交给个人或者未纳入运输企业管理名录的单位运输的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a08a39b5cd4dd6 := inBand 1000000 10000000
theorem rule_ff8081819ff54ab801a08a39b5cd4dd6 (fen : Nat) :
    fine_ff8081819ff54ab801a08a39b5cd4dd6 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a08a39b5cd4dd6 999999, fine_ff8081819ff54ab801a08a39b5cd4dd6 1000000, fine_ff8081819ff54ab801a08a39b5cd4dd6 10000000, fine_ff8081819ff54ab801a08a39b5cd4dd6 10000001) =
    (false, true, true, false) := by decide

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文
第三十八条　违反本条例第十七条第五项规定，管理责任人将生活垃圾交由不符合规定的单位收集运输的，由城市管理部门责令改正，并处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8081819ff54ab801a08a394fc24dcd := inBand 100000 500000
theorem rule_ff8081819ff54ab801a08a394fc24dcd (fen : Nat) :
    fine_ff8081819ff54ab801a08a394fc24dcd fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff54ab801a08a394fc24dcd 99999, fine_ff8081819ff54ab801a08a394fc24dcd 100000, fine_ff8081819ff54ab801a08a394fc24dcd 500000, fine_ff8081819ff54ab801a08a394fc24dcd 500001) =
    (false, true, true, false) := by decide

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文
第三十六条　违反本条例第十条第五项规定，在禁止吸烟的场所吸烟且不听劝阻的，由卫生健康部门处五十元以上二百元以下罚款。
违反本条例第十条第九项规定，违反规定燃放烟花爆竹的，由公安机关责令停止燃放，对个人处一百元以上五百元以下罚款；对单位处五百元罚款，并可以对直接责任人或者单位负责人处一百元以上五百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081819ff541ea01a08a3aab785ad7 := inBand 5000 20000
theorem rule_ff8081819ff541ea01a08a3aab785ad7 (fen : Nat) :
    fine_ff8081819ff541ea01a08a3aab785ad7 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff541ea01a08a3aab785ad7 4999, fine_ff8081819ff541ea01a08a3aab785ad7 5000, fine_ff8081819ff541ea01a08a3aab785ad7 20000, fine_ff8081819ff541ea01a08a3aab785ad7 20001) =
    (false, true, true, false) := by decide

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文
第四十条　违反本条例第十六条第二款规定，损毁、擅自移动、人为干扰在线监测设备正常运行或者篡改、伪造监测数据的，由所在地环境保护主管部门或者综合执法部门责令改正；拒不改正的，处5万元以上10万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def fine_4028abcc61277793016127fc7f703d7d := inBand 5000000 10000000
theorem rule_4028abcc61277793016127fc7f703d7d (fen : Nat) :
    fine_4028abcc61277793016127fc7f703d7d fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016127fc7f703d7d 4999999, fine_4028abcc61277793016127fc7f703d7d 5000000, fine_4028abcc61277793016127fc7f703d7d 10000000, fine_4028abcc61277793016127fc7f703d7d 10000001) =
    (false, true, true, false) := by decide

/- 《襄阳市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5
原文
第五十一条　违反本条例第二十八条第二款规定，排放不符合标准的水产养殖尾水的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff8081819ff54ab801a08a3914044dc5 := inBand 10000000 100000000
theorem rule_ff8081819ff54ab801a08a3914044dc5 (fen : Nat) :
    fine_ff8081819ff54ab801a08a3914044dc5 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081819ff54ab801a08a3914044dc5 9999999, fine_ff8081819ff54ab801a08a3914044dc5 10000000, fine_ff8081819ff54ab801a08a3914044dc5 100000000, fine_ff8081819ff54ab801a08a3914044dc5 100000001) =
    (false, true, true, false) := by decide

/- 《襄阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a
原文
第三十条　违反本条例第二十一条第二款规定，损坏或者擅自移动海绵城市设施警示标识标牌的，由住房和城市更新、城市管理或者其他有关部门按照职责分工，责令改正，限期恢复原状；逾期未改正的，处二百元以上一千元以下罚款；造成损失的，依法承担责任。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff808181927f127601941bef03497f9a := inBand 20000 100000
theorem rule_ff808181927f127601941bef03497f9a (fen : Nat) :
    fine_ff808181927f127601941bef03497f9a fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff808181927f127601941bef03497f9a 19999, fine_ff808181927f127601941bef03497f9a 20000, fine_ff808181927f127601941bef03497f9a 100000, fine_ff808181927f127601941bef03497f9a 100001) =
    (false, true, true, false) := by decide

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文
第九条　电动自行车实行实名登记管理制度。
电动自行车所有人自购车之日起三十日内，应当向公安机关申请登记，现场交验车辆并提交下列材料：
（一）车辆所有人身份证明；
（二）购车发票或者车辆的其他合法来源证明；
（三）车辆整车出厂合格证明；
（四）法律、法规规定的其他证明、凭证。
公安机关对于符合条件的，应当予以登记，并发放登记证书、号牌和行驶证；对于不符合登记条件的，应当向申请人说明不予登记的理由。
公安机关可以制作电动自行车电子行驶证，与行驶证具有同等法律效力。
期限余量 · 「自行车所有人自购车之日起三十日内」
-/
def left_ff808081774c7a3d01774cd0c5770026 := remaining .day 30
theorem rule_ff808081774c7a3d01774cd0c5770026 (used : Nat) :
    (∃ r : Int, left_ff808081774c7a3d01774cd0c5770026 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081774c7a3d01774cd0c5770026 .day 29, left_ff808081774c7a3d01774cd0c5770026 .day 30, left_ff808081774c7a3d01774cd0c5770026 .day 31, left_ff808081774c7a3d01774cd0c5770026 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《襄阳市鱼梁洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3a6efd4de5
原文
第十六条　违反本条例规定，有下列行为之一的，由鱼梁洲管理机构综合执法部门按照以下规定处罚：
（一）违反第十三条第二项的规定，攀折、践踏、损毁花草竹木的，责令停止违法行为，予以警告，可以处五十元以上二百元以下的罚款；情节严重的，处二百元以上一千元以下的罚款。
（二）违反第十三条第三项的规定，露天焚烧秸秆、落叶等产生烟尘污染的物质的，责令改正，可以处五百元以上二千元以下的罚款。
（三）违反第十三条第五项的规定，擅自摆摊设点、兜售物品的，责令停止违法行为，予以警告，可以处二十元以上二百元以下的罚款；情节严重的，处二百元以上一千元以下的罚款。
罚款区间 · 「二十元以上二百元以下的罚款」
-/
def fine_ff8081819ff54ab801a08a3a6efd4de5 := inBand 2000 20000
theorem rule_ff8081819ff54ab801a08a3a6efd4de5 (fen : Nat) :
    fine_ff8081819ff54ab801a08a3a6efd4de5 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (fine_ff8081819ff54ab801a08a3a6efd4de5 1999, fine_ff8081819ff54ab801a08a3a6efd4de5 2000, fine_ff8081819ff54ab801a08a3a6efd4de5 20000, fine_ff8081819ff54ab801a08a3a6efd4de5 20001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
