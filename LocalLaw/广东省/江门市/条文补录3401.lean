import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《江门市谭江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdbf1172e30e3
原文节选
第三十二条（节选）　流域内各级人民政府及相关主管部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未完成河（段）长责任制所规定的目标，造成水质污染或者水环境功能退化的；（二）违法审批环境影响评价文件的；（三）不依法履行监督管理职责造成流域严重水质污染、生态破坏的；（四）发现污染和破坏流域水质违法行为或者接到举报不依法调查处理的；（五）截留、挪用潭江水资源保护专项资金的；（六）有法律法规规定的其他违法行为的。
列举行为处分核对
-/
def check_ed93aaefa81e_32 : Rule := ⟨"流域内各级人民政府及相关主管部门", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未完成河（段）长责任制所规定的目标，造成水质污染或者水环境功能退化的", ["违法审批环境影响评价文件的", "不依法履行监督管理职责造成流域严重水质污染、生态破坏的", "发现污染和破坏流域水质违法行为或者接到举报不依法调查处理的", "截留、挪用潭江水资源保护专项资金的", "有法律法规规定的其他违法行为的"]⟩
theorem rule_ed93aaefa81e_32 (e : Evidence) :
    review check_ed93aaefa81e_32 e = .matched ↔ supported check_ed93aaefa81e_32 e :=
  matched_iff check_ed93aaefa81e_32 e
example : tests check_ed93aaefa81e_32 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
