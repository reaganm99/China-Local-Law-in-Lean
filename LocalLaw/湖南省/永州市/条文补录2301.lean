import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文节选
第十五条（节选）　向市人民代表大会及其常务委员会提出地方性法规案，应当同时提出法规草案及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_bb2df585d2b3_15 : Rule := ⟨"向市人民代表大会及其常务委员会提出地方性法规案，", "同时提出法规草案及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_bb2df585d2b3_15 (e : Evidence) :
    review check_bb2df585d2b3_15 e = .met ↔ fulfilled check_bb2df585d2b3_15 e :=
  met_iff check_bb2df585d2b3_15 e
example : tests check_bb2df585d2b3_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第二十条（节选）　市、县（区）人民政府文物行政部门应当根据不同文物的保护需要，制定文物保护单位和未核定为文物保护单位的不可移动文物的具体保护措施，并公告施行。
并列行为核对
-/
def check_a45f5beba1f6_20 : Rule := ⟨"市、县（区）人民政府文物行政部门", "根据不同文物的保护需要，制定文物保护单位和未核定为文物保护单位的不可移动文物的具体保护措施", .none, "公告施行"⟩
theorem rule_a45f5beba1f6_20 (e : Evidence) :
    review check_a45f5beba1f6_20 e = .met ↔ fulfilled check_a45f5beba1f6_20 e :=
  met_iff check_a45f5beba1f6_20 e
example : tests check_a45f5beba1f6_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《永州市城乡农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d310bc5d11796
原文节选
第十八条（节选）　应当制定食用农产品抽样检验计划并严格落实，
并列行为核对
-/
def check_24c5a6cae68f_18 : Rule := ⟨"", "制定食用农产品抽样检验计划", .none, "严格落实"⟩
theorem rule_24c5a6cae68f_18 (e : Evidence) :
    review check_24c5a6cae68f_18 e = .met ↔ fulfilled check_24c5a6cae68f_18 e :=
  met_iff check_24c5a6cae68f_18 e
example : tests check_24c5a6cae68f_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第二十七条（节选）　清单的制定应当由市人民政府经过征求公众意见等程序，并向社会公布。
并列公开核对
-/
def check_3ac8cd2d41a5_27 : Rule := ⟨"清单的制定", "由市人民政府经过征求公众意见等程序", .audience "向社会", "公布"⟩
theorem rule_3ac8cd2d41a5_27 (e : Evidence) :
    review check_3ac8cd2d41a5_27 e = .met ↔ fulfilled check_3ac8cd2d41a5_27 e :=
  met_iff check_3ac8cd2d41a5_27 e
example : tests check_3ac8cd2d41a5_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
