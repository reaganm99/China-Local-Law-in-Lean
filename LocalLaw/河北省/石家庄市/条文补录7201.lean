import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第四十一条（节选）　园林部门与城市管理综合行政执法部门建立执法协调联动工作机制，
制度建设动作核对
-/
def check_89b2e074d9b3_41 : Rule :=
  ⟨"园林部门与城市管理综合行政执法部门", .stated, "", .establish, none, "执法协调联动工作机制"⟩
theorem rule_89b2e074d9b3_41 (e : Evidence) :
    review check_89b2e074d9b3_41 e = .matched ↔ confirmed check_89b2e074d9b3_41 e :=
  matched_iff check_89b2e074d9b3_41 e
example : tests check_89b2e074d9b3_41 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文节选
第二十条（节选）　重点管理区实行养犬登记和年检制度，
制度运行与推行核对
-/
def check_f99258281e6d_20 : Rule :=
  ⟨"重点管理区", .stated, "", .operate, none, "养犬登记和年检制度"⟩
theorem rule_f99258281e6d_20 (e : Evidence) :
    review check_f99258281e6d_20 e = .matched ↔ confirmed check_f99258281e6d_20 e :=
  matched_iff check_f99258281e6d_20 e
example : tests check_f99258281e6d_20 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第五条（节选）　本市实行城乡规划委员会审议制度。
制度运行与推行核对
-/
def check_c9f8eb2faa87_5 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "城乡规划委员会审议制度"⟩
theorem rule_c9f8eb2faa87_5 (e : Evidence) :
    review check_c9f8eb2faa87_5 e = .matched ↔ confirmed check_c9f8eb2faa87_5 e :=
  matched_iff check_c9f8eb2faa87_5 e
example : tests check_c9f8eb2faa87_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第二十九条（节选）　本市建设实行规划许可制度。
制度运行与推行核对
-/
def check_c9f8eb2faa87_29 : Rule :=
  ⟨"本市建设", .stated, "", .operate, none, "规划许可制度"⟩
theorem rule_c9f8eb2faa87_29 (e : Evidence) :
    review check_c9f8eb2faa87_29 e = .matched ↔ confirmed check_c9f8eb2faa87_29 e :=
  matched_iff check_c9f8eb2faa87_29 e
example : tests check_c9f8eb2faa87_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第十一条（节选）　绿地系统规划确定的各类城市绿地实行绿线管理制度。
制度运行与推行核对
-/
def check_0e413a032353_11 : Rule :=
  ⟨"绿地系统规划确定的各类城市绿地", .stated, "", .operate, none, "绿线管理制度"⟩
theorem rule_0e413a032353_11 (e : Evidence) :
    review check_0e413a032353_11 e = .matched ↔ confirmed check_0e413a032353_11 e :=
  matched_iff check_0e413a032353_11 e
example : tests check_0e413a032353_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第十条（节选）　城市市容和环境卫生实行责任区制度。
制度运行与推行核对
-/
def check_8483990dde02_10 : Rule :=
  ⟨"城市市容和环境卫生", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_8483990dde02_10 (e : Evidence) :
    review check_8483990dde02_10 e = .matched ↔ confirmed check_8483990dde02_10 e :=
  matched_iff check_8483990dde02_10 e
example : tests check_8483990dde02_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第二十八条（节选）　机动车污染防治实行污染物排放总量控制制度，
制度运行与推行核对
-/
def check_685506ab50f3_28 : Rule :=
  ⟨"机动车污染防治", .stated, "", .operate, none, "污染物排放总量控制制度"⟩
theorem rule_685506ab50f3_28 (e : Evidence) :
    review check_685506ab50f3_28 e = .matched ↔ confirmed check_685506ab50f3_28 e :=
  matched_iff check_685506ab50f3_28 e
example : tests check_685506ab50f3_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《石家庄市岗南黄壁庄水库饮用水水源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24
原文节选
第五条（节选）　市人民政府实行水环境保护目标责任制和考核评价制度，
制度运行与推行核对
-/
def check_4af2a121340d_5 : Rule :=
  ⟨"市人民政府", .stated, "", .operate, none, "水环境保护目标责任制和考核评价制度"⟩
theorem rule_4af2a121340d_5 (e : Evidence) :
    review check_4af2a121340d_5 e = .matched ↔ confirmed check_4af2a121340d_5 e :=
  matched_iff check_4af2a121340d_5 e
example : tests check_4af2a121340d_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第二十一条（节选）　地下水取用水实行总量控制和水位控制制度。
制度运行与推行核对
-/
def check_c434f227a4e4_21 : Rule :=
  ⟨"地下水取用水", .stated, "", .operate, none, "总量控制和水位控制制度"⟩
theorem rule_c434f227a4e4_21 (e : Evidence) :
    review check_c434f227a4e4_21 e = .matched ↔ confirmed check_c434f227a4e4_21 e :=
  matched_iff check_c434f227a4e4_21 e
example : tests check_c434f227a4e4_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第二十八条（节选）　用水实行总量控制和定额管理相结合的制度。
制度运行与推行核对
-/
def check_c434f227a4e4_28 : Rule :=
  ⟨"用水", .stated, "", .operate, none, "总量控制和定额管理相结合的制度"⟩
theorem rule_c434f227a4e4_28 (e : Evidence) :
    review check_c434f227a4e4_28 e = .matched ↔ confirmed check_c434f227a4e4_28 e :=
  matched_iff check_c434f227a4e4_28 e
example : tests check_c434f227a4e4_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第二十条（节选）　本市建立健全行政保护、司法保护、社会保护、自我保护相结合的知识产权保护体系，
制度建立和完善分项核对
-/
def check_5e48f562cb68_20 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "行政保护、司法保护、社会保护、自我保护相结合的知识产权保护体系"⟩
theorem rule_5e48f562cb68_20 (e : Evidence) :
    review check_5e48f562cb68_20 e = .matched ↔ confirmed check_5e48f562cb68_20 e :=
  matched_iff check_5e48f562cb68_20 e
example : tests check_5e48f562cb68_20 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第二十七条（节选）　本市建立健全知识产权行政保护和司法保护衔接机制，
制度建立和完善分项核对
-/
def check_5e48f562cb68_27 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "知识产权行政保护和司法保护衔接机制"⟩
theorem rule_5e48f562cb68_27 (e : Evidence) :
    review check_5e48f562cb68_27 e = .matched ↔ confirmed check_5e48f562cb68_27 e :=
  matched_iff check_5e48f562cb68_27 e
example : tests check_5e48f562cb68_27 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第十六条（节选）　轨道交通建设用地使用权实行地表、地上、地下立体分层登记制度。
制度运行与推行核对
-/
def check_a4c2352d23d0_16 : Rule :=
  ⟨"轨道交通建设用地使用权", .stated, "", .operate, none, "地表、地上、地下立体分层登记制度"⟩
theorem rule_a4c2352d23d0_16 (e : Evidence) :
    review check_a4c2352d23d0_16 e = .matched ↔ confirmed check_a4c2352d23d0_16 e :=
  matched_iff check_a4c2352d23d0_16 e
example : tests check_a4c2352d23d0_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《石家庄高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906f2fc14afc
原文节选
第十二条（节选）　管委会受市人民政府委托对管理区域内的土地实施统一管理。
制度运行与推行核对
-/
def check_cddf7c614ada_12 : Rule :=
  ⟨"管委会受市人民政府委托对管理区域内的土地", .stated, "", .implement, none, "统一管理"⟩
theorem rule_cddf7c614ada_12 (e : Evidence) :
    review check_cddf7c614ada_12 e = .matched ↔ confirmed check_cddf7c614ada_12 e :=
  matched_iff check_cddf7c614ada_12 e
example : tests check_cddf7c614ada_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
