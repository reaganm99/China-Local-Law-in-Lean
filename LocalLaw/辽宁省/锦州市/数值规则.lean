import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《锦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018591bad9452697
原文
第十六条　户外广告设施、招牌的设置和管理应当遵守下列规定：
（一）大型户外广告设施的设置应当依法经过批准，其他户外广告设施、招牌的设置应当报送备案，具体办法由市人民政府制定。
（二）法律、法规规定户外广告设施建设需要领取建设工程规划许可证的，依照有关规定执行。
（三）户外广告设施、招牌应当按照批准或者备案的位置、尺寸、材质、样式、颜色、效果图等进行设置，不得擅自变更。
（四）设置人应当加强户外广告设施、招牌日常管理，保持外型美观、安全牢固和亮化设施功能完好，出现外型污损、字体残缺、灯光显示不完整等影响市容的，及时维修或者更换。
违反本条第一款第一项规定，未经批准擅自设置大型户外广告，影响市容的，责令其停止违法行为，限期清理、拆除或者采取其他补救措施，并可处一千元罚款，情节较重的处五千元罚款，情节严重的处一万元罚款。
违反本条第一款第三项、第四项规定的，责令限期改正；逾期不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff808181857bbb76018591bad9452697 := inBand 50000 500000
theorem rule_ff808181857bbb76018591bad9452697 (fen : Nat) :
    fine_ff808181857bbb76018591bad9452697 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff808181857bbb76018591bad9452697 49999, fine_ff808181857bbb76018591bad9452697 50000, fine_ff808181857bbb76018591bad9452697 500000, fine_ff808181857bbb76018591bad9452697 500001) =
    (false, true, true, false) := by decide

/- 《锦州市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abe188ae960db
原文
第十七条　违反本条例第十四条第二款规定，损毁、破坏海岸带防护设施的，由海洋行政主管部门责令停止违法行为，采取补救措施，处一万元以上五万元以下的罚款；造成损坏的，依法承担民事责任；应当给予治安管理处罚的，依照治安管理处罚法的规定处罚；构成犯罪的，依法追究刑事责任。
损毁、破坏海岸带防护设施，违反法律、法规对海洋特别保护区、自然保护区等特别保护区域保护规定的，依照有关法律、法规的规定执行。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081819a7c98d2019abe188ae960db := inBand 1000000 5000000
theorem rule_ff8081819a7c98d2019abe188ae960db (fen : Nat) :
    fine_ff8081819a7c98d2019abe188ae960db fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819a7c98d2019abe188ae960db 999999, fine_ff8081819a7c98d2019abe188ae960db 1000000, fine_ff8081819a7c98d2019abe188ae960db 5000000, fine_ff8081819a7c98d2019abe188ae960db 5000001) =
    (false, true, true, false) := by decide

/- 《锦州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bd9efd157d2b
原文
第十三条　违反本条例规定，未在指定的地点分类投放生活垃圾的，由市、县（市、区）人民政府环境卫生主管部门或者行使相对集中行政处罚权的部门按照职责分工，责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_ff8081819ff54ab801a0bd9efd157d2b := inBand 10000 50000
theorem rule_ff8081819ff54ab801a0bd9efd157d2b (fen : Nat) :
    fine_ff8081819ff54ab801a0bd9efd157d2b fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819ff54ab801a0bd9efd157d2b 9999, fine_ff8081819ff54ab801a0bd9efd157d2b 10000, fine_ff8081819ff54ab801a0bd9efd157d2b 50000, fine_ff8081819ff54ab801a0bd9efd157d2b 50001) =
    (false, true, true, false) := by decide

/- 《锦州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9f08dd79dc
原文
第十八条　违反本条例第七条、第八条、第十条规定，养殖专业户、散养户未采取有效措施导致畜禽养殖废弃物渗出、泄漏，或者直接向环境排放未经处理的畜禽养殖废弃物的，由市人民政府生态环境主管部门责令停止违法行为，限期采取有效措施消除污染，可以处三百元以上三千元以下的罚款。
排放畜禽养殖废弃物，违反法律、法规关于水污染防治、土壤污染防治、海洋环境保护、动物防疫等规定的，依照其规定执行。
罚款区间 · 「三百元以上三千元以下的罚款」
-/
def fine_ff8081819ff54a6401a0bd9f08dd79dc := inBand 30000 300000
theorem rule_ff8081819ff54a6401a0bd9f08dd79dc (fen : Nat) :
    fine_ff8081819ff54a6401a0bd9f08dd79dc fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (fine_ff8081819ff54a6401a0bd9f08dd79dc 29999, fine_ff8081819ff54a6401a0bd9f08dd79dc 30000, fine_ff8081819ff54a6401a0bd9f08dd79dc 300000, fine_ff8081819ff54a6401a0bd9f08dd79dc 300001) =
    (false, true, true, false) := by decide

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文
第十五条　市、县（市、区）人民政府文化旅游主管部门应当在红色资源名录公布之日起九十日内，对列入红色资源名录的旧址、纪念设施或者场所（以下简称红色旧址、纪念设施或者场所）设置保护标识；对列入红色资源名录的遗址（以下简称红色遗址）设置纪念标识。
纪念或者保护标识的样式由市人民政府文化旅游主管部门会同有关部门和单位提出，报市人民政府审定。
任何单位和个人不得涂污、损毁或者擅自设置、移动、拆除纪念或者保护标识。
期限余量 · 「九十日内」
-/
def left_ff8081818c24da9e018cf84e93c81f2f := remaining .day 90
theorem rule_ff8081818c24da9e018cf84e93c81f2f (used : Nat) :
    (∃ r : Int, left_ff8081818c24da9e018cf84e93c81f2f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff8081818c24da9e018cf84e93c81f2f .day 89, left_ff8081818c24da9e018cf84e93c81f2f .day 90, left_ff8081818c24da9e018cf84e93c81f2f .day 91, left_ff8081818c24da9e018cf84e93c81f2f .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《锦州市违法建设治理规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36578a3635a7
原文
第五条　对城镇规划区内未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设，尚可采取改正措施消除对规划实施的影响的，查处机关应当责令限期改正，并依法予以处罚。
有下列情形之一的，属于前款规定的尚可采取改正措施消除对规划实施的影响的违法建设：
（一）取得建设工程规划许可证但未按照许可的规定进行建设，在限期内采取局部拆除等整改措施，能够使建设工程符合许可要求的；
（二）未取得建设工程规划许可证即开工建设，但已取得城乡规划主管部门的建设工程设计方案审查文件，且建设内容符合或者采取局部拆除等整改措施后能够符合审查文件要求的；
（三）其他尚可采取改正措施消除对规划实施的影响的情形。
对违法建设是否属于可以采取改正措施的情形，查处机关应当书面征询城乡规划主管部门意见，城乡规划主管部门应当在五个工作日内作出书面认定，情况复杂的可延长至十个工作日。
期限余量 · 「五个工作日内」
-/
def left_ff8081817d283644017d36578a3635a7 := remaining .workday 5
theorem rule_ff8081817d283644017d36578a3635a7 (used : Nat) :
    (∃ r : Int, left_ff8081817d283644017d36578a3635a7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081817d283644017d36578a3635a7 .workday 4, left_ff8081817d283644017d36578a3635a7 .workday 5, left_ff8081817d283644017d36578a3635a7 .workday 6, left_ff8081817d283644017d36578a3635a7 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《锦州市锦凌水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfbc1beb0b2e
原文
第十七条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令停止违法行为，限期改正，予以相应处罚：
（一）在一级、二级保护区处置生活垃圾的，处十万元以上五十万元以下的罚款，并依法报经有批准权的人民政府批准，责令拆除或者关闭；
（二）在一级保护区从事网箱养殖、农业种植或者组织进行水上训练、露营、餐饮或者其他可能污染饮用水水体的活动的，处二万元以上十万元以下的罚款；个人在一级保护区内进行农业种植、水上训练、露营、餐饮或者从事其他可能污染饮用水水体的活动的，可以处五百元以下的罚款；
（三）个人在一级保护区放养畜禽，在水体中洗刷衣物或者其他生活物品的，可以处五百元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff80808176d83e4a0176dfbc1beb0b2e := inBand 2000000 10000000
theorem rule_ff80808176d83e4a0176dfbc1beb0b2e (fen : Nat) :
    fine_ff80808176d83e4a0176dfbc1beb0b2e fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff80808176d83e4a0176dfbc1beb0b2e 1999999, fine_ff80808176d83e4a0176dfbc1beb0b2e 2000000, fine_ff80808176d83e4a0176dfbc1beb0b2e 10000000, fine_ff80808176d83e4a0176dfbc1beb0b2e 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
