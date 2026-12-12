import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文
第二十一条　城市中的户外广告以及招牌、电子显示牌、灯箱、画廊、条幅、旗帜、充气装置、实物造型等户外设施，应当按照规定设置，符合城市容貌标准，内容健康、外型美观。
设置单位或者个人，应当定期对前款规定的户外广告等设施进行安全检查，加强日常维护保养，对图案、文字、灯光显示不全或者污浊、腐蚀、陈旧、破损的户外广告等设施，应当及时修复、清洗或者拆除。
设置大型户外广告必须征得市容环境卫生主管部门同意，并按照有关规定办理审批手续。
设置非大型户外广告设施的，应当自设置完成之日起十五日内，将具体位置、设置效果图和设置人及其联系方式等事项报告市容环境卫生主管部门。市容环境卫生主管部门应当对符合规定且权属清晰的非大型户外广告设施及时予以登记。
违反本条第三款规定，未经市容环境卫生主管部门同意，擅自设置大型户外广告，影响市容的，由市容环境卫生主管部门责令停止违法行为，限期清理、拆除或者采取其他补救措施；逾期不改正的，处以五千元以上三万元以下罚款。违反本条第四款规定，设置非大型户外广告设施未按照规定向市容环境卫生主管部门报告的，由市容环境卫生主管部门责令限期改正。
期限余量 · 「自设置完成之日起十五日内」
-/
def left_ff8081818c24e05b018ce7194a1f5d8d := remaining .day 15
theorem rule_ff8081818c24e05b018ce7194a1f5d8d (used : Nat) :
    (∃ r : Int, left_ff8081818c24e05b018ce7194a1f5d8d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818c24e05b018ce7194a1f5d8d .day 14, left_ff8081818c24e05b018ce7194a1f5d8d .day 15, left_ff8081818c24e05b018ce7194a1f5d8d .day 16, left_ff8081818c24e05b018ce7194a1f5d8d .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文
第五十三条　违反本条例第四十四条规定，在农村地区从事生产加工、旅游、餐饮、提供住宿服务等经营活动，未按照相关规定建设相应的污水预处理设施的，由生态环境主管部门责令限期改正；逾期不改正或者造成严重后果的，处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff808181a1cf065401a2107d03c80423 := inBand 300000 3000000
theorem rule_ff808181a1cf065401a2107d03c80423 (fen : Nat) :
    fine_ff808181a1cf065401a2107d03c80423 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff808181a1cf065401a2107d03c80423 299999, fine_ff808181a1cf065401a2107d03c80423 300000, fine_ff808181a1cf065401a2107d03c80423 3000000, fine_ff808181a1cf065401a2107d03c80423 3000001) =
    (false, true, true, false) := by decide

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文
第三十二条　违反本条例第十二条第（四）项规定，从建筑物中抛掷物品的，由公安机关依法及时调查，查清责任人，予以警告或者处以一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff808181813cac0801814d46f17d5f25 := inBand 10000 50000
theorem rule_ff808181813cac0801814d46f17d5f25 (fen : Nat) :
    fine_ff808181813cac0801814d46f17d5f25 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808181813cac0801814d46f17d5f25 9999, fine_ff808181813cac0801814d46f17d5f25 10000, fine_ff808181813cac0801814d46f17d5f25 50000, fine_ff808181813cac0801814d46f17d5f25 50001) =
    (false, true, true, false) := by decide

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文
第十八条　经村民会议或者村民代表会议讨论同意的村庄规划草案，由镇人民政府报上一级人民政府审批。
镇人民政府应当于村庄规划被批准之日起十个工作日内将其在村民委员会公告栏、公共场所公告，并在政府网站长期公布。
期限余量 · 「十个工作日内」
-/
def left_ff8081817bca2118017bca88da370094 := remaining .workday 10
theorem rule_ff8081817bca2118017bca88da370094 (used : Nat) :
    (∃ r : Int, left_ff8081817bca2118017bca88da370094 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081817bca2118017bca88da370094 .workday 9, left_ff8081817bca2118017bca88da370094 .workday 10, left_ff8081817bca2118017bca88da370094 .workday 11, left_ff8081817bca2118017bca88da370094 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文
第二十九条　违反本条例规定，畜禽养殖户在禁养区内建设畜禽养殖场的，由市、县（市、区）人民政府生态环境主管部门责令停止违法行为；拒不停止违法行为的，处五万元以上十万元以下的罚款，并报县级以上人民政府责令拆除或者关闭。法律、法规另有规定的，从其规定。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff808181a1cf000801a2107a00bc381a := inBand 5000000 10000000
theorem rule_ff808181a1cf000801a2107a00bc381a (fen : Nat) :
    fine_ff808181a1cf000801a2107a00bc381a fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff808181a1cf000801a2107a00bc381a 4999999, fine_ff808181a1cf000801a2107a00bc381a 5000000, fine_ff808181a1cf000801a2107a00bc381a 10000000, fine_ff808181a1cf000801a2107a00bc381a 10000001) =
    (false, true, true, false) := by decide

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文
第三十七条　违反本条例第二十五条规定，未建立废渣等石材废物管理台账并如实记录的，由生态环境主管部门责令改正；拒不改正的，处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def fine_ff808181a1cf04ce01a21082b0f80993 := inBand 5000000 20000000
theorem rule_ff808181a1cf04ce01a21082b0f80993 (fen : Nat) :
    fine_ff808181a1cf04ce01a21082b0f80993 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff808181a1cf04ce01a21082b0f80993 4999999, fine_ff808181a1cf04ce01a21082b0f80993 5000000, fine_ff808181a1cf04ce01a21082b0f80993 20000000, fine_ff808181a1cf04ce01a21082b0f80993 20000001) =
    (false, true, true, false) := by decide

/- 《云浮市磨刀山遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d
原文
第二十八条　违反本条例第十四条第一款第六项规定，损毁、拆除或者擅自移动遗址保护标志的，由文物行政部门给予警告，可以并处二百元以上五百元以下罚款。
违反本条例第十四条第一款第八项规定，在磨刀山遗址保护范围内种植危害遗址安全的深根系植物的，由有关主管部门责令停止违法行为，可以处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff80818194a5cf290194de2295df602d := inBand 100000 1000000
theorem rule_ff80818194a5cf290194de2295df602d (fen : Nat) :
    fine_ff80818194a5cf290194de2295df602d fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff80818194a5cf290194de2295df602d 99999, fine_ff80818194a5cf290194de2295df602d 100000, fine_ff80818194a5cf290194de2295df602d 1000000, fine_ff80818194a5cf290194de2295df602d 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
