import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文
第十九条　传统村落保护发展规划经批准后，县（区）人民政府应当自批准之日起二十个工作日内向社会公布，接受公众查询和监督。
期限余量 · 「自批准之日起二十个工作日内」
-/
def left_ff80808172b5fee80172cc4e2c000bee := remaining .workday 20
theorem rule_ff80808172b5fee80172cc4e2c000bee (used : Nat) :
    (∃ r : Int, left_ff80808172b5fee80172cc4e2c000bee .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff80808172b5fee80172cc4e2c000bee .workday 19, left_ff80808172b5fee80172cc4e2c000bee .workday 20, left_ff80808172b5fee80172cc4e2c000bee .workday 21, left_ff80808172b5fee80172cc4e2c000bee .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文
第三十四条　违反本条例第二十六条第二款规定，未经公园广场管理机构书面同意利用公园广场场地或者设施举办活动的，由城市管理执法主管部门责令改正；拒不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181813ca9990181482a3d4d3c94 := inBand 100000 500000
theorem rule_ff808181813ca9990181482a3d4d3c94 (fen : Nat) :
    fine_ff808181813ca9990181482a3d4d3c94 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181813ca9990181482a3d4d3c94 99999, fine_ff808181813ca9990181482a3d4d3c94 100000, fine_ff808181813ca9990181482a3d4d3c94 500000, fine_ff808181813ca9990181482a3d4d3c94 500001) =
    (false, true, true, false) := by decide

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文
第三十二条　农贸市场开办者违反本条例第二十二条第五项规定的，由市场监督管理部门责令改正；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff80818188d322d5018949820e59746c := inBand 100000 1000000
theorem rule_ff80818188d322d5018949820e59746c (fen : Nat) :
    fine_ff80818188d322d5018949820e59746c fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff80818188d322d5018949820e59746c 99999, fine_ff80818188d322d5018949820e59746c 100000, fine_ff80818188d322d5018949820e59746c 1000000, fine_ff80818188d322d5018949820e59746c 1000001) =
    (false, true, true, false) := by decide

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文
第二十二条　历史城区、历史地段、历史建筑等保护规划由市人民政府审批。在报送审批前，组织编制机关应当依法将保护规划草案予以公示，并采取论证会、听证会或者其他方式征求专家和公众意见，公示时间不少于三十日。
保护规划报送审批文件中应当附具意见采纳情况及理由；经听证的，还应当附具听证笔录。
保护规划应当自批准之日起二十日内，在政府网站和主要新闻媒体上公布，接受公众查询和监督。
期限余量 · 「自批准之日起二十日内」
-/
def left_ff80808177e75f8801784358689c5e69 := remaining .day 20
theorem rule_ff80808177e75f8801784358689c5e69 (used : Nat) :
    (∃ r : Int, left_ff80808177e75f8801784358689c5e69 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80808177e75f8801784358689c5e69 .day 19, left_ff80808177e75f8801784358689c5e69 .day 20, left_ff80808177e75f8801784358689c5e69 .day 21, left_ff80808177e75f8801784358689c5e69 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文
第三十七条　下列信息自形成或者变更之日起二十日内应当向社会公开：
（一）经依法批准或者批准修改的城市绿地系统规划；
（二）经依法划定或者调整的城市绿线；
（三）城市绿化行政许可条件、程序以及依法作出的行政许可决定；
（四）城市绿化监督检查的情况以及处理结果；
（五）其他依照法律、法规和国家有关规定应当主动公开的信息。
期限余量 · 「自形成或者变更之日起二十日内」
-/
def left_2c90e5ba65c68cf70166535c601d03b4 := remaining .day 20
theorem rule_2c90e5ba65c68cf70166535c601d03b4 (used : Nat) :
    (∃ r : Int, left_2c90e5ba65c68cf70166535c601d03b4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_2c90e5ba65c68cf70166535c601d03b4 .day 19, left_2c90e5ba65c68cf70166535c601d03b4 .day 20, left_2c90e5ba65c68cf70166535c601d03b4 .day 21, left_2c90e5ba65c68cf70166535c601d03b4 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《柳州市天然水域垂钓管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a7cfe604440
原文
第十三条　违反本规定第五条第二项至第四项规定的，由渔业行政主管部门或者市城市管理综合执法主管部门按照职责分工责令停止违法行为，没收钓获物，可以并处五十元以上两百元以下罚款；情节严重的，没收钓获物，并处两百元以上一千元以下罚款。
罚款区间 · 「两百元以上一千元以下罚款」
-/
def fine_ff808181862eda2a01863a7cfe604440 := inBand 20000 100000
theorem rule_ff808181862eda2a01863a7cfe604440 (fen : Nat) :
    fine_ff808181862eda2a01863a7cfe604440 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff808181862eda2a01863a7cfe604440 19999, fine_ff808181862eda2a01863a7cfe604440 20000, fine_ff808181862eda2a01863a7cfe604440 100000, fine_ff808181862eda2a01863a7cfe604440 100001) =
    (false, true, true, false) := by decide

/- 《柳州市木结构房屋连片村寨消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e6a2ef6d65
原文
第二十二条　违反本条例第二十一条第一项、第二项规定的，由消防救援机构责令改正，并对单位处五千元以上五万元以下罚款；对个人处警告或者五百元以下罚款；违反第三项至第六项规定，尚未造成火灾事故的，依据村寨村规民约有关防火安全内容进行处理。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081818def4e1c018e08e6a2ef6d65 := inBand 500000 5000000
theorem rule_ff8081818def4e1c018e08e6a2ef6d65 (fen : Nat) :
    fine_ff8081818def4e1c018e08e6a2ef6d65 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081818def4e1c018e08e6a2ef6d65 499999, fine_ff8081818def4e1c018e08e6a2ef6d65 500000, fine_ff8081818def4e1c018e08e6a2ef6d65 5000000, fine_ff8081818def4e1c018e08e6a2ef6d65 5000001) =
    (false, true, true, false) := by decide

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
原文
第三十二条　违反本条例第二十八条规定，有下列情形之一的，由公安机关交通管理部门责令限期改正；逾期不改正的，对经营者处二千元以上二万元以下罚款：
（一）违反第四项规定，公共停车场未设置视频监控、出入口控制、车辆识别等安全技术防范系统或者系统不能正常运行的；
（二）违反第五项规定，未将停车泊位相关信息数据上传至全市停车信息管理平台的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff80818181d8254f0182107ef99b27b8 := inBand 200000 2000000
theorem rule_ff80818181d8254f0182107ef99b27b8 (fen : Nat) :
    fine_ff80818181d8254f0182107ef99b27b8 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff80818181d8254f0182107ef99b27b8 199999, fine_ff80818181d8254f0182107ef99b27b8 200000, fine_ff80818181d8254f0182107ef99b27b8 2000000, fine_ff80818181d8254f0182107ef99b27b8 2000001) =
    (false, true, true, false) := by decide

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文
第五十四条　违反本条例第四十条第二款规定，擅自在开放性水域释放或者丢弃巴西龟、福寿螺、牛蛙等外来物种的，由市、县（区）农业农村主管部门责令限期捕回、找回释放或者丢弃的外来物种，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081817b9fa3e0017bab57eab4307e := inBand 1000000 5000000
theorem rule_ff8081817b9fa3e0017bab57eab4307e (fen : Nat) :
    fine_ff8081817b9fa3e0017bab57eab4307e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817b9fa3e0017bab57eab4307e 999999, fine_ff8081817b9fa3e0017bab57eab4307e 1000000, fine_ff8081817b9fa3e0017bab57eab4307e 5000000, fine_ff8081817b9fa3e0017bab57eab4307e 5000001) =
    (false, true, true, false) := by decide

/- 《柳州市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e2323a9586c
原文
第九条　违反本规定第七条规定的，由消防救援机构责令改正，并对单位处五千元以上五万元以下罚款，对个人处警告或者五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff808181927f093101929e2323a9586c := inBand 500000 5000000
theorem rule_ff808181927f093101929e2323a9586c (fen : Nat) :
    fine_ff808181927f093101929e2323a9586c fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808181927f093101929e2323a9586c 499999, fine_ff808181927f093101929e2323a9586c 500000, fine_ff808181927f093101929e2323a9586c 5000000, fine_ff808181927f093101929e2323a9586c 5000001) =
    (false, true, true, false) := by decide

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文
第三十二条　违反本条例第二十一条第二款规定，未对畜禽粪便、尸体和污水等废弃物进行科学处置造成污染的，由环境保护主管部门责令限期改正，逾期不改正，对规模化养殖的，依照有关法律、法规处罚；对非规模化养殖的，可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8080816facb59c016fad373e91014c := inBand 50000 200000
theorem rule_ff8080816facb59c016fad373e91014c (fen : Nat) :
    fine_ff8080816facb59c016fad373e91014c fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8080816facb59c016fad373e91014c 49999, fine_ff8080816facb59c016fad373e91014c 50000, fine_ff8080816facb59c016fad373e91014c 200000, fine_ff8080816facb59c016fad373e91014c 200001) =
    (false, true, true, false) := by decide

/- 《柳州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913997aab568f
原文
第二十一条　违反本规定第十五条第二款规定，未建立台账或者未执行联单管理制度的，由城市管理执法主管部门责令改正，并处三千元以上一万元以下的罚款。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def fine_ff80818198a7eafa019913997aab568f := inBand 300000 1000000
theorem rule_ff80818198a7eafa019913997aab568f (fen : Nat) :
    fine_ff80818198a7eafa019913997aab568f fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_ff80818198a7eafa019913997aab568f 299999, fine_ff80818198a7eafa019913997aab568f 300000, fine_ff80818198a7eafa019913997aab568f 1000000, fine_ff80818198a7eafa019913997aab568f 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
