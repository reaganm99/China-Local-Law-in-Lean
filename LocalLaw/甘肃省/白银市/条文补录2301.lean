import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第十四条（节选）　提出法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_e4ca6d605263_14 : Rule := ⟨"提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_e4ca6d605263_14 (e : Evidence) :
    review check_e4ca6d605263_14 e = .met ↔ fulfilled check_e4ca6d605263_14 e :=
  met_iff check_e4ca6d605263_14 e
example : tests check_e4ca6d605263_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文节选
第三十三条（节选）　建制镇人民政府、街道办事处应当对城市管理综合执法工作予以协助，并组织协调相关单位配合派驻在本辖区的城市管理综合执法机构开展执法活动。
并列行为核对
-/
def check_8915c30b0427_33 : Rule := ⟨"建制镇人民政府、街道办事处", "对城市管理综合执法工作予以协助", .none, "组织协调相关单位配合派驻在本辖区的城市管理综合执法机构开展执法活动"⟩
theorem rule_8915c30b0427_33 (e : Evidence) :
    review check_8915c30b0427_33 e = .met ↔ fulfilled check_8915c30b0427_33 e :=
  met_iff check_8915c30b0427_33 e
example : tests check_8915c30b0427_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文节选
第十一条（节选）　市、县（区）自然资源行政主管部门应当会同本级城市绿地行政主管部门，依据国土空间总体规划、城市绿地系统专项规划划定城市绿线，并向社会公布，
并列公开核对
-/
def check_096385870b5a_11 : Rule := ⟨"市、县（区）自然资源行政主管部门", "会同本级城市绿地行政主管部门，依据国土空间总体规划、城市绿地系统专项规划划定城市绿线", .audience "向社会", "公布"⟩
theorem rule_096385870b5a_11 (e : Evidence) :
    review check_096385870b5a_11 e = .met ↔ fulfilled check_096385870b5a_11 e :=
  met_iff check_096385870b5a_11 e
example : tests check_096385870b5a_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第二十二条（节选）　城镇再生水实行有偿使用，再生水的水价应当在县级以上人民政府统筹协调下由供需双方协商确定，并实行阶梯递减式价格机制。
并列行为核对
-/
def check_fb37517ae2c8_22 : Rule := ⟨"城镇再生水实行有偿使用，再生水的水价", "在县级以上人民政府统筹协调下由供需双方协商确定", .none, "实行阶梯递减式价格机制"⟩
theorem rule_fb37517ae2c8_22 (e : Evidence) :
    review check_fb37517ae2c8_22 e = .met ↔ fulfilled check_fb37517ae2c8_22 e :=
  met_iff check_fb37517ae2c8_22 e
example : tests check_fb37517ae2c8_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第四十七条（节选）　市、县（区）人民政府有关部门编制的相关规划中涉及黄河文化保护用地布局与空间管控的内容，应当纳入国土空间详细规划，并依法向社会公布。
并列依据核对
-/
def check_4f6fbe856662_47 : Rule := ⟨"市、县（区）人民政府有关部门编制的相关规划中涉及黄河文化保护用地布局与空间管控的内容，", "纳入国土空间详细规划", .legalBasis "依法", "向社会公布"⟩
theorem rule_4f6fbe856662_47 (e : Evidence) :
    review check_4f6fbe856662_47 e = .met ↔ fulfilled check_4f6fbe856662_47 e :=
  met_iff check_4f6fbe856662_47 e
example : tests check_4f6fbe856662_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
