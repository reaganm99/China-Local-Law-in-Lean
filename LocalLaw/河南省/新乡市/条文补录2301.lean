import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文节选
第二十六条（节选）　在考古调查、勘探中发现文化遗存，需要进行考古发掘的，考古发掘单位应当在考古发掘结束后，向省级以上文物行政主管部门提交结项报告，并向市、县（市、区）文物行政主管部门提交考古发掘工作总结、提出保护工作建议。
并列行为核对
-/
def check_0b76e1a64b9a_26 : Rule := ⟨"在考古调查、勘探中发现文化遗存，需要进行考古发掘的，考古发掘单位", "在考古发掘结束后，向省级以上文物行政主管部门提交结项报告", .none, "向市、县（市、区）文物行政主管部门提交考古发掘工作总结、提出保护工作建议"⟩
theorem rule_0b76e1a64b9a_26 (e : Evidence) :
    review check_0b76e1a64b9a_26 e = .met ↔ fulfilled check_0b76e1a64b9a_26 e :=
  met_iff check_0b76e1a64b9a_26 e
example : tests check_0b76e1a64b9a_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文节选
第十条（节选）　中小学校、幼儿园专项规划应当经本级人民政府批准，并报同级人民代表大会常务委员会备案。
并列行为核对
-/
def check_bc5d833a08e2_10 : Rule := ⟨"中小学校、幼儿园专项规划", "经本级人民政府批准", .none, "报同级人民代表大会常务委员会备案"⟩
theorem rule_bc5d833a08e2_10 (e : Evidence) :
    review check_bc5d833a08e2_10 e = .met ↔ fulfilled check_bc5d833a08e2_10 e :=
  met_iff check_bc5d833a08e2_10 e
example : tests check_bc5d833a08e2_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《新乡市北部矿山生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7
原文节选
第二十七条（节选）　市、北部矿山所在地县级人民政府自然资源和规划部门应当运用信息技术手段，建立北部矿山生态保护与修复综合监测网络，对矿山开发利用、保护管理、修复治理等活动实施动态监测，并将有关情况向社会公开。
并列行为核对
-/
def check_01f1c77c94f8_27 : Rule := ⟨"市、北部矿山所在地县级人民政府自然资源和规划部门", "运用信息技术手段，建立北部矿山生态保护与修复综合监测网络，对矿山开发利用、保护管理、修复治理等活动实施动态监测", .none, "将有关情况向社会公开"⟩
theorem rule_01f1c77c94f8_27 (e : Evidence) :
    review check_01f1c77c94f8_27 e = .met ↔ fulfilled check_01f1c77c94f8_27 e :=
  met_iff check_01f1c77c94f8_27 e
example : tests check_01f1c77c94f8_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第二十六条（节选）　在城市的公共绿地内开设商业、服务摊点的，应当持市场监督管理行政主管部门批准的营业执照，在公共绿地管理单位指定的地点从事经营活动，并遵守公共绿地和市场监督管理的规定。
并列行为核对
-/
def check_bb090d543ca6_26 : Rule := ⟨"在城市的公共绿地内开设商业、服务摊点的，", "持市场监督管理行政主管部门批准的营业执照，在公共绿地管理单位指定的地点从事经营活动", .none, "遵守公共绿地和市场监督管理的规定"⟩
theorem rule_bb090d543ca6_26 (e : Evidence) :
    review check_bb090d543ca6_26 e = .met ↔ fulfilled check_bb090d543ca6_26 e :=
  met_iff check_bb090d543ca6_26 e
example : tests check_bb090d543ca6_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第二十六条（节选）　市、县（市、区）人民政府城市绿化、交通运输、林业部门新建绿化工程时应当选用不易产生飞絮的绿化树木，并逐步更换现有易产生飞絮的绿化树木。
并列行为核对
-/
def check_91996095d3f3_26 : Rule := ⟨"市、县（市、区）人民政府城市绿化、交通运输、林业部门新建绿化工程时", "选用不易产生飞絮的绿化树木", .none, "逐步更换现有易产生飞絮的绿化树木"⟩
theorem rule_91996095d3f3_26 (e : Evidence) :
    review check_91996095d3f3_26 e = .met ↔ fulfilled check_91996095d3f3_26 e :=
  met_iff check_91996095d3f3_26 e
example : tests check_91996095d3f3_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
